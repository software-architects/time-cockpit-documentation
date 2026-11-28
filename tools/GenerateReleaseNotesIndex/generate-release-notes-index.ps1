# Generates the release notes overview: doc/release-notes/overview.md (English) and
# de/doc/release-notes/ueberblick.md (German). One section per year, newest month first,
# each month linked with the main changes from its front-matter description
# ("time cockpit release notes for November 2026: <changes>.").
#
# The months are the ones in doc/toc.yml, so the overview lists exactly what the navigation
# lists. A month file that is not in the navigation stays out: silently when the page carries
# "_noindex: true" (kept out on purpose, such as an empty stub or a copy), otherwise with a
# warning, because then the toc entry was most likely forgotten. Hub pages link this overview instead of a fixed month, so a
# new month needs no link changes: add doc/release-notes/YYYY-MM.md (and the German page) and
# its doc/toc.yml entry, and the next build lists it here. Runs before "docfx build"
# (build.ps1 does this). The output is committed; never edit the two generated pages by hand.

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$utf8 = New-Object System.Text.UTF8Encoding $false

. (Join-Path $PSScriptRoot "..\Shared\toc.ps1")   # Remove-Quotes, Read-Toc, Get-TocHrefs

function Read-FrontMatter([string]$path) {
    $text = [System.IO.File]::ReadAllText($path, $utf8)
    $result = @{ Description = ""; Heading = ""; NoIndex = $false }
    if ($text -match '(?s)^---\r?\n(.*?)\r?\n---') {
        foreach ($line in ($Matches[1] -split '\r?\n')) {
            if ($line -match '^description:\s*(.*)$') { $result.Description = (Remove-Quotes $Matches[1]) }
            elseif ($line -match '^_noindex:\s*true\s*$') { $result.NoIndex = $true }
        }
    }
    if ($text -match '(?m)^#\s+(.+?)\s*$') { $result.Heading = $Matches[1] }
    return $result
}

# "time cockpit release notes for November 2026: new colours, ..." -> "New colours, ...".
# Drops the "<product> release notes <month> <year>:" prefix in its English and German forms,
# starts with a capital letter and ends with a period, so every line of the overview reads alike.
function Get-Changes([string]$description) {
    $changes = $description.Trim()
    if ($changes -match '^(?:time cockpit\s+)?release notes(?:\s+von time cockpit)?(?:\s+for|\s+für)?\s+\S+\s+\d{4}\s*[:.]\s*(.+)$') {
        $changes = $Matches[1].Trim()
    }
    if (-not $changes) { return "" }
    # Capital letter only for an ordinary lowercase word: "time cockpit" and "sidekick" stay lowercase
    # (brand names), and so does a word with a capital inside it such as "iOS" or "macOS".
    if ($changes -cmatch '^[a-zäöü]' -and $changes -cnotmatch '^(?:time cockpit|sidekick)\b' -and $changes -cnotmatch '^[a-z]+[A-Z]') {
        $changes = $changes.Substring(0, 1).ToUpperInvariant() + $changes.Substring(1)
    }
    if ($changes -notmatch '[.!?]$') { $changes += "." }
    return $changes
}

# Month file names (YYYY-MM.md) in the navigation. The German toc is generated from the English
# one and the German month pages use the same file names, so one list serves both languages.
$tocMonths = @(Get-TocHrefs (Read-Toc (Join-Path $repoRoot "doc\toc.yml")) |
    Where-Object { $_ -match '^release-notes/\d{4}-\d{2}\.md$' } |
    ForEach-Object { $_.Substring('release-notes/'.Length) })

function Write-Overview([string]$folder, [string]$outFile, [hashtable]$text) {
    $all = @(Get-ChildItem -LiteralPath $folder -Filter "*.md" | Where-Object { $_.Name -match '^\d{4}-\d{2}\.md$' })
    foreach ($f in $all | Where-Object { $tocMonths -notcontains $_.Name -and -not (Read-FrontMatter $_.FullName).NoIndex }) {
        Write-Warning "generate-release-notes-index: $($f.FullName) is not in doc/toc.yml and is left out of the overview."
    }
    foreach ($m in $tocMonths | Where-Object { -not (Test-Path -LiteralPath (Join-Path $folder $_)) }) {
        Write-Warning "generate-release-notes-index: doc/toc.yml lists $m, but $folder has no such page; the month is missing from $outFile."
    }
    $files = @($all | Where-Object { $tocMonths -contains $_.Name } | Sort-Object Name -Descending)
    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.Append("---`n")
    [void]$sb.Append("title: $($text.Title)`n")
    [void]$sb.Append("description: `"$($text.Description)`"`n")
    if ($text.EnPage) { [void]$sb.Append("en_page: $($text.EnPage)`n") }
    [void]$sb.Append("---`n")
    [void]$sb.Append("# $($text.Title)`n`n")
    [void]$sb.Append("$($text.Intro)`n")
    [void]$sb.Append("`n<!-- $($text.Generated) -->`n")
    $year = ""
    foreach ($f in $files) {
        $fm = Read-FrontMatter $f.FullName
        $y = $f.Name.Substring(0, 4)
        if ($y -ne $year) { [void]$sb.Append("`n## $y`n`n"); $year = $y }
        $changes = Get-Changes $fm.Description
        $label = if ($fm.Heading) { $fm.Heading } else { $f.BaseName }
        # German links are written in the form relink-de.ps1 would produce (~/doc/...), so the build
        # does not rewrite the generated page a second time.
        $href = "$($text.LinkPrefix)$($f.Name)"
        if ($changes) { [void]$sb.Append("- [$label]($href): $changes`n") }
        else { [void]$sb.Append("- [$label]($href)`n") }
    }
    [System.IO.File]::WriteAllText($outFile, $sb.ToString(), $utf8)
    Write-Host "generate-release-notes-index: $($files.Count) months -> $outFile"
}

Write-Overview (Join-Path $repoRoot "doc\release-notes") (Join-Path $repoRoot "doc\release-notes\overview.md") @{
    Title       = "Release Notes"
    Description = "All time cockpit release notes by year, newest first, with the main changes of each month."
    Intro       = "A new version of time cockpit reaches Prod around the 10th of each month; Preview and the release candidate (RC) get it earlier. The [Release Plan](~/doc/getting-started/web-client.md#release-plan) describes these environments."
    LinkPrefix  = ""
    Generated   = "Generated by tools/GenerateReleaseNotesIndex/generate-release-notes-index.ps1 from the release notes. Do not edit by hand."
}

Write-Overview (Join-Path $repoRoot "de\doc\release-notes") (Join-Path $repoRoot "de\doc\release-notes\ueberblick.md") @{
    Title       = "Release Notes"
    Description = "Alle Release Notes von time cockpit nach Jahr, die neuesten zuerst, mit den wichtigsten Änderungen jedes Monats."
    Intro       = "Eine neue Version von time cockpit erscheint ungefähr am 10. jedes Monats in Prod; Preview und der Release Candidate (RC) bekommen sie früher. Diese Umgebungen beschreibt der [Release-Plan](~/doc/erste-schritte/web-client.md#release-plan)."
    LinkPrefix  = "~/doc/release-notes/"
    Generated   = "Erzeugt von tools/GenerateReleaseNotesIndex/generate-release-notes-index.ps1 aus den Release Notes. Nicht von Hand bearbeiten."
    EnPage      = "doc/release-notes/overview.md"
}
