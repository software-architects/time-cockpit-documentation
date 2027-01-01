# Updates the generated parts of the release notes overview: doc/release-notes/overview.md (English) and
# de/doc/release-notes/ueberblick.md (German). Everything else on the two pages is written by hand. Generated are
#   - the blocks between "<!-- name: ... -->" and "<!-- /name -->": next-release and planned-dates
#     (release-calendar.ps1) and months, the links to all release notes in a grid of years and months
#   - the current version of every environment in <span class="tc-env-version" data-stage="...">
#
# The months are the ones in doc/toc.yml, so the overview lists exactly what the navigation
# lists. A month file that is not in the navigation stays out: silently when the page carries
# "_noindex: true" (kept out on purpose, such as an empty stub or a copy), otherwise with a
# warning, because then the toc entry was most likely forgotten. Hub pages link this overview instead of a fixed month, so a
# new month needs no link changes: add doc/release-notes/YYYY-MM.md (and the German page) and
# its doc/toc.yml entry, and the next build lists it here. Runs before "docfx build"
# (build.ps1 does this). The output is committed.
#
# It also shows in which environment (Dev, Preview, RC, Prod) a version of the web client is, from
# doc/release-notes/environments.yml, in both languages:
#   - month pages not in Prod yet: a badge and a sentence below the heading, between the comments
#     "<!-- stage: ... -->" and "<!-- /stage -->"; removed again when the month is in Prod
#   - overview: these months and the one in Prod in the colour of their environment, split diagonally when
#     several environments have the same version, with all four badges as the key below the grid
#   - navigation tree: the badges behind the same months, one per environment, as CSS rules between "/* toc-stages: ... */" and
#     "/* /toc-stages */" in tctemplate/public/main.css (one rule serves both languages, the file names are the same)
#   - documentation of features that are not in Prod yet, marked by hand with the version that brings them:
#     "<!-- since: 2027.02 --><!-- /since -->". On a line of its own it gets the badge and a sentence, within a line only
#     the badge; directly below the heading of a page it stands for the whole page, which then has the badge in the
#     navigation tree too. When the version is in Prod, the marker is removed with everything in it.
#     A feature of sidekick or of the desktop applications names the product, "<!-- since: sidekick 2027.01 -->" or
#     "<!-- since: desktop 2027.01 -->": they are published on their own and have their own lines in environments.yml.

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
# Windows PowerShell reads a script without a byte order mark as ANSI and would write broken umlauts into the German pages.
if ('ü'.Length -ne 1) { throw "Save generate-release-notes-index.ps1 as UTF-8 with BOM." }
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$utf8 = New-Object System.Text.UTF8Encoding $false

. (Join-Path $PSScriptRoot "..\Shared\toc.ps1")   # Remove-Quotes, Read-Toc, Get-TocHrefs
. (Join-Path $PSScriptRoot "..\Shared\environments.ps1")   # Read-Environments

function Read-FrontMatter([string]$path) {
    $text = [System.IO.File]::ReadAllText($path, $utf8)
    $result = @{ Heading = ""; NoIndex = $false }
    if ($text -match '(?s)^---\r?\n(.*?)\r?\n---') {
        foreach ($line in ($Matches[1] -split '\r?\n')) {
            if ($line -match '^_noindex:\s*true\s*$') { $result.NoIndex = $true }
        }
    }
    if ($text -match '(?m)^#\s+(.+?)\s*$') { $result.Heading = $Matches[1] }
    return $result
}

# Month file names (YYYY-MM.md) in the navigation. The German toc is generated from the English
# one and the German month pages use the same file names, so one list serves both languages.
$tocMonths = @(Get-TocHrefs (Read-Toc (Join-Path $repoRoot "doc\toc.yml")) |
    Where-Object { $_ -match '^release-notes/\d{4}-\d{2}\.md$' } |
    ForEach-Object { $_.Substring('release-notes/'.Length) })

# Whether the overview may link the page of a month: it exists and is in the navigation. A page outside the navigation
# is kept out on purpose or not finished yet.
function Test-MonthPage([string]$folder, [string]$name) {
    return $tocMonths -contains $name -and (Test-Path -LiteralPath (Join-Path $folder $name))
}

# --- Environments ----------------------------------------------------------------------

# The environment closest to Prod that has the month; $null when it is in Prod. A month newer than all
# environments counts as the first one (Dev, for sidekick Preview): that gets it with the next deployment.
function Get-Stage([string]$month, [string]$product = 'web') {
    $stages = @($productStages[$product])
    for ($i = $stages.Count - 1; $i -ge 0; $i--) {
        if ($month -le $allEnvironments[$product][$stages[$i]]) {
            if ($stages[$i] -eq 'prod') { return $null }
            return $stages[$i]
        }
    }
    return $stages[0]
}

# All environments that have exactly this month, Prod first; otherwise the next one to get it. Empty for older months.
function Get-Stages([string]$month) {
    $stages = @('prod', 'rc', 'preview', 'dev' | Where-Object { $environments[$_] -eq $month })
    if ($stages) { return $stages }
    return Get-Stage $month
}

function Get-StageBadge([string]$stage) {
    return "<span class=`"tc-stage`" data-stage=`"$stage`">$($stageNames[$stage])</span>"
}

# Writes the file only when the text changed, so an unchanged page keeps its timestamp.
function Save-IfChanged([string]$path, [string]$old, [string]$new) {
    if ($new -ceq $old) { return }
    [System.IO.File]::WriteAllText($path, $new, $utf8)
    Write-Host "generate-release-notes-index: updated $path"
}

# The sentence that says when a version in Preview or the RC goes to Prod: by the rule, or with the date when a holiday or
# release-dates.yml moved it.
function Get-ProdSentence([string]$month, [string]$stage, [hashtable]$text) {
    $release = $releases | Where-Object { $_.Month.ToString('yyyy-MM', $invariant) -eq $month }
    if (-not $release -or $release.Prod.Date -eq (Get-SecondMonday $release.Month)) { return $text.ProdByRule[$stage] }
    return $text.ProdOnDay[$stage] -f (Format-Day $release.Prod.Date $text.Calendar)
}

# Sets, updates or removes the stage below the heading of every month page.
function Update-MonthPages([string]$folder, [hashtable]$text) {
    foreach ($name in $tocMonths) {
        $path = Join-Path $folder $name
        if (-not (Test-Path -LiteralPath $path)) { continue }
        $old = [System.IO.File]::ReadAllText($path, $utf8)
        $nl = if ($old.Contains("`r`n")) { "`r`n" } else { "`n" }
        $new = [regex]::Replace($old, '(?s)\r?\n<!-- stage: .*?<!-- /stage -->\r?\n', '')
        $month = [System.IO.Path]::GetFileNameWithoutExtension($name)
        $stage = Get-Stage $month
        if ($stage) {
            $sentence = $text[$stage]
            if ($stage -ne 'dev') { $sentence += " $(Get-ProdSentence $month $stage $text)" }
            $heading = [regex]::Match($new, '(?m)^# .+\n')
            if (-not $heading.Success) { throw "${path}: no heading found for the stage." }
            $block = @(
                ''
                "<!-- stage: $($text.Generated) -->"
                '<div class="tc-stage-line">'
                (Get-StageBadge $stage)
                ''
                "$sentence [$($text.LinkText)]($($text.Environments))"
                ''
                '</div>'
                '<!-- /stage -->'
                ''
            ) -join $nl
            $new = $new.Insert($heading.Index + $heading.Length, $block)
        }
        Save-IfChanged $path $old $new
    }
}

# Fills the markers "<!-- since: 2027.02 --><!-- /since -->" in all pages of a language and removes those whose version is
# in Prod. Returns the pages that have one directly below their heading, for the navigation tree.
function Update-FeatureStages([string]$folder, [hashtable]$text) {
    $marker = '(?s)<!-- since: (?<version>[^\r\n]*?) -->.*?<!-- /since -->'
    foreach ($file in Get-ChildItem -LiteralPath $folder -Recurse -Filter '*.md') {
        $path = $file.FullName
        $old = [System.IO.File]::ReadAllText($path, $utf8)
        if (-not $old.Contains('<!-- since:')) { continue }
        $nl = if ($old.Contains("`r`n")) { "`r`n" } else { "`n" }
        $new = $old.Replace("`r`n", "`n")
        $found = [regex]::Matches($new, $marker)
        if ($found.Count -ne [regex]::Matches($new, '<!-- since:').Count) { throw "${path}: a 'since' marker has no '<!-- /since -->'." }
        # From the last to the first, so that the positions stay right.
        foreach ($m in @($found) | Sort-Object Index -Descending) {
            $version = $m.Groups['version'].Value
            if ($version -cnotmatch '^(?:(sidekick|desktop) )?(\d{4}\.(?:0[1-9]|1[0-2]))$') { throw "${path}: '$version' is not a version like 2027.01, sidekick 2027.01 or desktop 2027.01." }
            $product = if ($Matches[1]) { $Matches[1] } else { 'web' }
            $month = $Matches[2].Replace('.', '-')
            $stage = Get-Stage $month $product
            $words = if ($product -eq 'web') { $text } else { $text[$product] }   # Feature, BadgeTitle, LinkText, Environments
            $end = $m.Index + $m.Length
            $startsLine = $m.Index -eq 0 -or $new[$m.Index - 1] -eq "`n"
            $ownLine = $startsLine -and ($end -eq $new.Length -or $new[$end] -eq "`n")
            # Markdown reads a line that starts with a comment as HTML and would show its links and bold text as typed.
            if ($startsLine -and -not $ownLine) { throw "${path}: put the 'since' marker of version $version on a line of its own or behind some text." }
            if (-not $stage) {
                $start = $m.Index
                if ($ownLine) {
                    # with the line and the blank line below it
                    while ($end -lt $new.Length -and $new[$end] -eq "`n") { $end++ }
                }
                elseif ($new[$start - 1] -eq ' ') { $start-- }
                $new = $new.Remove($start, $end - $start)
                continue
            }
            if ($ownLine) {
                $name = Format-Month ([datetime]::ParseExact($month, 'yyyy-MM', $invariant)) $text.Calendar
                if (Test-MonthPage (Join-Path $folder 'release-notes') "$month.md") { $name = "[$name](~/doc/release-notes/$month.md)" }
                $sentence = $words.Feature[$stage] -f $name
                if ($product -eq 'web' -and $stage -ne 'dev') { $sentence += " $(Get-ProdSentence $month $stage $text)" }
                $content = @(
                    ''
                    '<div class="tc-stage-line">'
                    (Get-StageBadge $stage)
                    ''
                    "$sentence [$($words.LinkText)]($($words.Environments))"
                    ''
                    '</div>'
                    ''
                ) -join "`n"
                if ($new.Substring(0, $m.Index) -match '(?m)^# .+\n\n\z') {
                    @{ Href = $path.Substring($folder.Length + 1).Replace('\', '/') -replace '\.md$', '.html'; Stage = $stage }
                }
            }
            else { $content = "[$(Get-StageBadge $stage)]($($words.Environments) `"$($words.BadgeTitle[$stage])`")" }
            $new = $new.Remove($m.Index, $m.Length).Insert($m.Index, "<!-- since: $version -->$content<!-- /since -->")
        }
        Save-IfChanged $path $old $new.Replace("`n", $nl)
    }
}

# Writes the badges in the navigation tree: one rule per month and environment. main.css says where the four places are.
# $newPages: whole pages about a feature that is not in Prod yet (Update-FeatureStages).
function Update-TocStages([string]$path, [object[]]$newPages) {
    $old = [System.IO.File]::ReadAllText($path, $utf8)
    $nl = if ($old.Contains("`r`n")) { "`r`n" } else { "`n" }
    $rules = foreach ($name in $tocMonths | Sort-Object -Descending) {
        $month = [System.IO.Path]::GetFileNameWithoutExtension($name)
        $link = "a[href$=`"/release-notes/$month.html`"]"
        $places = ".toc $link::before", ".toc $link::after", ".toc li:has(> $link)::before", ".toc li:has(> $link)::after"
        $place = 0
        foreach ($stage in Get-Stages $month | Where-Object { $_ }) {
            "$($places[$place++]) {"
            "  background-color: var(--tc-stage-$stage);"
            "  content: `"$($stageNames[$stage])`";"
            '}'
            ''
        }
    }
    $rules = @($rules) + @(foreach ($page in $newPages) {
        ".toc a[href$=`"/$($page.Href)`"]::after {"
        "  background-color: var(--tc-stage-$($page.Stage));"
        "  content: `"$($stageNames[$page.Stage])`";"
        '}'
        ''
    })
    $match = [regex]::Matches($old, '(?s)(?<=/\* toc-stages: [^\r\n]*\*/\r?\n).*?(?=/\* /toc-stages \*/)')
    if ($match.Count -ne 1) { throw "${path}: expected one block 'toc-stages'." }
    $block = (@($rules) + '') -join $nl
    if (-not $rules) { $block = '' }
    Save-IfChanged $path $old $old.Remove($match[0].Index, $match[0].Length).Insert($match[0].Index, $block)
}

$allEnvironments = Read-Environments (Join-Path $repoRoot "doc\release-notes\environments.yml")
$environments = $allEnvironments.web   # the release notes and the release plan are about the web client
. (Join-Path $PSScriptRoot "release-calendar.ps1")   # Get-Calendar, $calendarText
$stageNames = @{ dev = 'Dev'; preview = 'Preview'; rc = 'RC'; prod = 'Prod' }

# --- Overview --------------------------------------------------------------------------

# All release notes as a table: one row per year, newest first, one column per month. Months without a page stay empty.
function Get-Months([string]$folder, [string]$linkPrefix, [hashtable]$text) {
    $all = @(Get-ChildItem -LiteralPath $folder -Filter "*.md" | Where-Object { $_.Name -match '^\d{4}-\d{2}\.md$' })
    foreach ($f in $all | Where-Object { $tocMonths -notcontains $_.Name -and -not (Read-FrontMatter $_.FullName).NoIndex }) {
        Write-Warning "generate-release-notes-index: $($f.FullName) is not in doc/toc.yml and is left out of the overview."
    }
    foreach ($m in $tocMonths | Where-Object { -not (Test-Path -LiteralPath (Join-Path $folder $_)) }) {
        Write-Warning "generate-release-notes-index: doc/toc.yml lists $m, but $folder has no such page; the month is missing from the overview."
    }
    $years = $all | Where-Object { $tocMonths -contains $_.Name } | Sort-Object Name -Descending |
        Group-Object { $_.Name.Substring(0, 4) } | Sort-Object Name -Descending   # PowerShell 7 sorts the groups ascending
    $short = $text.Months | ForEach-Object { $_.Substring(0, 3) }
    $lines = foreach ($year in $years) {
        $cells = foreach ($number in 1..12) {
            $month = '{0}-{1:00}' -f $year.Name, $number
            if ($year.Group.Name -notcontains "$month.md") { ' '; continue }
            # German links are written in the form relink-de.ps1 would produce (~/doc/...), so the build
            # does not rewrite the page a second time.
            $stages = @(Get-Stages $month | Where-Object { $_ })   # the cell is split between them
            $title = "$($text.Months[$number - 1]) $($year.Name)"
            if ($stages) { $title += " ($(($stages | ForEach-Object { $stageNames[$_] }) -join ', '))" }
            $link = "[$($short[$number - 1])]($linkPrefix$month.md `"$title`")"
            if ($stages) { "<span data-stage=`"$stages`">$link</span>" } else { $link }
        }
        "| **$($year.Name)** | $($cells -join ' | ') |"
    }
    $result = @('<div class="tc-release-months">', '', "| $($text.Year) | $($short -join ' | ') |", ('|---' * 13 + '|')) + $lines
    $key = 'prod', 'rc', 'preview', 'dev' | ForEach-Object { Get-StageBadge $_ }
    return ($result + @('', ($key -join ' '), '', '</div>')) -join "`n"
}

function Update-Overview([string]$path, [string]$linkPrefix, [string]$versionLabel, [hashtable]$text) {
    $folder = Split-Path $path -Parent
    $old = [System.IO.File]::ReadAllText($path, $utf8)
    $nl = if ($old.Contains("`r`n")) { "`r`n" } else { "`n" }
    $new = $old.Replace("`r`n", "`n")
    $blocks = @{
        'next-release'  = Get-NextRelease $text
        'months'        = Get-Months $folder $linkPrefix $text
        'planned-dates' = Get-PlannedDates $folder $text
    }
    foreach ($name in $blocks.Keys) {
        $match = [regex]::Matches($new, "(?s)(?<=<!-- ${name}: [^\n]*-->\n).*?(?=<!-- /$name -->)")
        if ($match.Count -ne 1) { throw "${path}: expected one block '$name'." }
        $new = $new.Remove($match[0].Index, $match[0].Length).Insert($match[0].Index, "`n$($blocks[$name])`n`n")
    }
    foreach ($stage in 'dev', 'preview', 'rc', 'prod') {
        $month = $environments[$stage]
        $version = $month.Replace('-', '.')
        if (Test-MonthPage $folder "$month.md") { $version = "[$((Read-FrontMatter (Join-Path $folder "$month.md")).Heading)]($linkPrefix$month.md)" }
        $pattern = "(<span class=`"tc-env-version`" data-stage=`"$stage`">).*?(</span>)"
        if ([regex]::Matches($new, $pattern).Count -ne 1) { throw "${path}: expected one tc-env-version for $stage." }
        $new = [regex]::Replace($new, $pattern, "`${1}<small>$versionLabel</small><br>$version`${2}")
    }
    Save-IfChanged $path $old $new.Replace("`n", $nl)
}

Update-Overview (Join-Path $repoRoot "doc\release-notes\overview.md") "" "Current version:" $calendarText.en
Update-Overview (Join-Path $repoRoot "de\doc\release-notes\ueberblick.md") "~/doc/release-notes/" "Aktuelle Version:" $calendarText.de

$stageText = @{
    en = @{
        dev         = "**Not in Prod yet.** The web client has this version only in Dev for now. We are still working on it, and these release notes can change."
        preview     = "**Not in Prod yet.** The web client has this version in Preview for now."
        rc          = "**Not in Prod yet.** The web client has this version as the release candidate (RC) for now."
        ProdByRule  = @{
            preview = "Prod gets a new version on the second Monday of each month."
            rc      = "It goes to Prod next, on the second Monday of the month."
        }
        ProdOnDay   = @{
            preview = "It goes to Prod on {0} in the evening."
            rc      = "It goes to Prod next, on {0} in the evening."
        }
        Calendar    = $calendarText.en
        # {0} is the month with a link to its release notes
        Feature     = @{
            dev     = "**Not in Prod yet.** What is described here comes with version {0}, which is only in Dev for now. We are still working on it, and it can change."
            preview = "**Not in Prod yet.** What is described here comes with version {0}, which is in Preview for now."
            rc      = "**Not in Prod yet.** What is described here comes with version {0}, which is the release candidate (RC) for now."
        }
        BadgeTitle  = @{ dev = "Not in Prod yet, only in Dev for now"; preview = "Not in Prod yet, in Preview for now"; rc = "Not in Prod yet, in the release candidate for now" }
        LinkText    = "Which environment do I have?"
        Environments = "~/doc/release-notes/overview.md#environments"
        Generated   = "generated from environments.yml, do not edit by hand"
        # sidekick and desktop: the first environment also stands for a version no feed has yet (Get-Stage), and these
        # products are published less often than Dev. So its texts say who gets the version first, not that it is there.
        sidekick    = @{
            Feature      = @{ preview = "**Not released yet.** What is described here comes with the version {0} of sidekick. Pre-release versions get it first: to receive them, switch on **Get pre-release versions** in sidekick." }
            BadgeTitle   = @{ preview = "Not released yet, pre-release versions of sidekick get it first" }
            LinkText     = "Updates of sidekick"
            Environments = "~/doc/sidekick/installation-and-pairing.md#autostart-and-updates"
        }
        desktop     = @{
            Feature      = @{
                dev     = "**Not in Prod yet.** What is described here comes with the version {0} of the full client and OnCockpit Admin. The dev feed gets it first."
                preview = "**Not in Prod yet.** What is described here comes with the version {0} of the full client and OnCockpit Admin, which is in the preview feed for now."
            }
            BadgeTitle   = @{ dev = "Not in Prod yet, the dev feed gets it first"; preview = "Not in Prod yet, in the preview feed for now" }
            LinkText     = "Which feed do I have?"
            Environments = "~/doc/mcp/oncockpit-admin-local.md#prerequisites"
        }
    }
    de = @{
        dev         = "**Noch nicht in Prod.** Der Web-Client hat diese Version derzeit nur in Dev. Wir arbeiten noch daran, und diese Release Notes können sich ändern."
        preview     = "**Noch nicht in Prod.** Der Web-Client hat diese Version derzeit in Preview."
        rc          = "**Noch nicht in Prod.** Der Web-Client hat diese Version derzeit als Release Candidate (RC)."
        ProdByRule  = @{
            preview = "Prod bekommt eine neue Version am zweiten Montag jedes Monats."
            rc      = "Sie kommt als Nächstes in Prod, am zweiten Montag des Monats."
        }
        ProdOnDay   = @{
            preview = "In Prod kommt sie am {0} abends."
            rc      = "Sie kommt als Nächstes in Prod, am {0} abends."
        }
        Calendar    = $calendarText.de
        # {0} as above
        Feature     = @{
            dev     = "**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version {0}, die es derzeit nur in Dev gibt. Wir arbeiten noch daran, und es kann sich ändern."
            preview = "**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version {0}, die es derzeit in Preview gibt."
            rc      = "**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version {0}, die es derzeit als Release Candidate (RC) gibt."
        }
        BadgeTitle  = @{ dev = "Noch nicht in Prod, derzeit nur in Dev"; preview = "Noch nicht in Prod, derzeit in Preview"; rc = "Noch nicht in Prod, derzeit im Release Candidate" }
        LinkText    = "Welche Umgebung habe ich?"
        Environments = "~/doc/release-notes/ueberblick.md#umgebungen"
        Generated   = "erzeugt aus environments.yml, nicht von Hand bearbeiten"
        sidekick    = @{
            Feature      = @{ preview = "**Noch nicht veröffentlicht.** Was hier beschrieben ist, kommt mit der Version {0} von sidekick. Vorabversionen bekommen es zuerst: Um sie zu erhalten, schalten Sie in sidekick **Vorabversionen erhalten** ein." }
            BadgeTitle   = @{ preview = "Noch nicht veröffentlicht, Vorabversionen von sidekick bekommen es zuerst" }
            LinkText     = "Updates von sidekick"
            Environments = "~/doc/sidekick/installation-und-koppeln.md#autostart-und-updates"
        }
        desktop     = @{
            Feature      = @{
                dev     = "**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version {0} des Fullclients und von OnCockpit Admin. Der Dev-Feed bekommt es zuerst."
                preview = "**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version {0} des Fullclients und von OnCockpit Admin, die es derzeit im Preview-Feed gibt."
            }
            BadgeTitle   = @{ dev = "Noch nicht in Prod, der Dev-Feed bekommt es zuerst"; preview = "Noch nicht in Prod, derzeit im Preview-Feed" }
            LinkText     = "Welchen Feed habe ich?"
            Environments = "~/doc/mcp/oncockpit-admin-lokal.md#voraussetzungen"
        }
    }
}

$newPages = foreach ($language in 'en', 'de') {
    $folder = Join-Path $repoRoot $(if ($language -eq 'en') { 'doc' } else { 'de\doc' })
    Update-MonthPages (Join-Path $folder 'release-notes') $stageText[$language]
    Update-FeatureStages $folder $stageText[$language]
}

Update-TocStages (Join-Path $repoRoot "tctemplate\public\main.css") $newPages
