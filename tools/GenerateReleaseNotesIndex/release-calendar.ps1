# The generated dates of the release notes overview: the next release and the planned dates of at least 12 versions,
# up to the end of a quarter, as a calendar with one quarter per row and as a table.
# Dot-sourced by generate-release-notes-index.ps1 after toc.ps1 (Remove-Quotes); needs $environments, Get-StageBadge and
# Test-MonthPage.
#
# The dates follow a rule (Prod on the evening of the second Monday of the month, see Get-Release); exceptions are in
# doc/release-notes/release-dates.yml. The calendar starts with the version after the one in Prod
# (doc/release-notes/environments.yml), not with today's date, so a build on another day gives the same pages.

$invariant = [System.Globalization.CultureInfo]::InvariantCulture

# --- Dates -----------------------------------------------------------------------------

# release-dates.yml: "2027.04 RC" -> date, only for dates that differ from the rule.
function Read-ReleaseDates([string]$path) {
    $result = @{}
    foreach ($line in (Get-Content -LiteralPath $path -Encoding UTF8)) {
        if ($line -match '^\s*(#|$)') { continue }
        if ($line -notmatch '^(\d{4}\.(?:0[1-9]|1[0-2])) (RC|PROD):\s*(\S+)\s*$') { throw "${path}: cannot read the line '$line'." }
        $key = "$($Matches[1]) $($Matches[2])"
        $value = Remove-Quotes $Matches[3]
        $date = [datetime]::MinValue
        if (-not [datetime]::TryParseExact($value, 'yyyy-MM-dd', $invariant, 'None', [ref]$date)) { throw "${path}: '$value' is not a date like 2027-04-14." }
        # Only warnings, because an unusual date can be right; most often it is a slip of the pen.
        if ($date.DayOfWeek -in 'Saturday', 'Sunday') {
            Write-Warning "generate-release-notes-index: $key is on a weekend ($value). The calendar shows no weekends in a narrow window."
        }
        $month = [datetime]::ParseExact($key.Substring(0, 7), 'yyyy.MM', $invariant)
        $earliest = if ($key.EndsWith('RC')) { $month.AddMonths(-1) } else { $month }
        if ($date -lt $earliest -or $date -ge $month.AddMonths(1)) {
            Write-Warning "generate-release-notes-index: the date of $key ($value) does not fit its version. Check doc/release-notes/release-dates.yml."
        }
        $result[$key] = $date
    }
    return $result
}

# Gregorian Easter Sunday (Meeus/Jones/Butcher).
function Get-Easter([int]$year) {
    $a = $year % 19
    $b = [math]::Floor($year / 100); $c = $year % 100
    $d = [math]::Floor($b / 4); $e = $b % 4
    $g = [math]::Floor((8 * $b + 13) / 25)
    $h = (19 * $a + $b - $d - $g + 15) % 30
    $i = [math]::Floor($c / 4); $k = $c % 4
    $l = (32 + 2 * $e + 2 * $i - $h - $k) % 7
    $m = [math]::Floor(($a + 11 * $h + 22 * $l) / 451)
    $n = $h + $l - 7 * $m + 114
    return [datetime]::new($year, [int][math]::Floor($n / 31), [int]($n % 31) + 1)
}

# Public holidays in Austria: date (yyyy-MM-dd) -> name in English and German.
function Get-Holidays([int]$year) {
    $easter = Get-Easter $year
    return @{
        "$year-01-01"                                 = @{ en = "New Year's Day"; de = 'Neujahr' }
        "$year-01-06"                                 = @{ en = 'Epiphany'; de = 'Heilige Drei Könige' }
        $easter.AddDays(1).ToString('yyyy-MM-dd')     = @{ en = 'Easter Monday'; de = 'Ostermontag' }
        "$year-05-01"                                 = @{ en = 'National Holiday'; de = 'Staatsfeiertag' }
        $easter.AddDays(39).ToString('yyyy-MM-dd')    = @{ en = 'Ascension Day'; de = 'Christi Himmelfahrt' }
        $easter.AddDays(50).ToString('yyyy-MM-dd')    = @{ en = 'Whit Monday'; de = 'Pfingstmontag' }
        $easter.AddDays(60).ToString('yyyy-MM-dd')    = @{ en = 'Corpus Christi'; de = 'Fronleichnam' }
        "$year-08-15"                                 = @{ en = 'Assumption Day'; de = 'Mariä Himmelfahrt' }
        "$year-10-26"                                 = @{ en = 'Austrian National Day'; de = 'Nationalfeiertag' }
        "$year-11-01"                                 = @{ en = "All Saints' Day"; de = 'Allerheiligen' }
        "$year-12-08"                                 = @{ en = 'Immaculate Conception'; de = 'Mariä Empfängnis' }
        "$year-12-25"                                 = @{ en = 'Christmas Day'; de = 'Christtag' }
        "$year-12-26"                                 = @{ en = "St. Stephen's Day"; de = 'Stefanitag' }
    }
}

function Get-HolidayName([datetime]$date) {
    if (-not $holidays.ContainsKey($date.Year)) { $holidays[$date.Year] = Get-Holidays $date.Year }
    return $holidays[$date.Year][$date.ToString('yyyy-MM-dd')]
}

function Get-SecondMonday([datetime]$month) {
    $first = [datetime]::new($month.Year, $month.Month, 1)
    return $first.AddDays((8 - [int]$first.DayOfWeek) % 7 + 7)
}

# The date from release-dates.yml, otherwise the date of the rule or the next day that is no holiday.
# Holiday is set when a holiday moved the date.
function Get-PlannedDate([datetime]$month, [string]$stage, [datetime]$date) {
    $key = "$($month.ToString('yyyy.MM', $invariant)) $stage"
    if ($exceptions.ContainsKey($key)) { return @{ Date = $exceptions[$key]; Holiday = $null } }
    $holiday = if (Get-HolidayName $date) { $date } else { $null }
    while (Get-HolidayName $date) { $date = $date.AddDays(1) }
    return @{ Date = $date; Holiday = $holiday }
}

function Get-Release([datetime]$month) {
    $monday = Get-SecondMonday $month
    $prod = Get-PlannedDate $month 'PROD' $monday
    $rc = Get-PlannedDate $month 'RC' $monday.AddDays(-14)
    # Two versions never overlap: Preview gets the next one after the previous one has reached Prod.
    $previous = $month.AddMonths(-1)
    $afterProd = (Get-PlannedDate $previous 'PROD' (Get-SecondMonday $previous)).Date.AddDays(1)
    $previewFrom = $monday.AddDays(-28)
    if ($previewFrom -lt $afterProd) { $previewFrom = $afterProd }
    $previewTo = $monday.AddDays(-21)
    if ($previewTo -ge $rc.Date) { $previewTo = $rc.Date.AddDays(-1) }   # the RC comes earlier than usual
    if ($previewTo -lt $previewFrom) { $previewTo = $previewFrom }   # Prod was a week late
    if ($rc.Date -le $previewTo -or $prod.Date -le $rc.Date) {
        throw "The dates of $($month.ToString('yyyy.MM', $invariant)) are not in the order Preview, RC, Prod. Check doc/release-notes/release-dates.yml."
    }
    return @{ Month = $month; PreviewFrom = $previewFrom; PreviewTo = $previewTo; Rc = $rc; Prod = $prod }
}

# --- Markdown --------------------------------------------------------------------------

function Format-Month([datetime]$date, [hashtable]$text) { return "$($text.Months[$date.Month - 1]) $($date.Year)" }

# With non-breaking spaces, so that a date never wraps.
function Format-Day([datetime]$date, [hashtable]$text, [switch]$NoWeekday) {
    $day = $date.ToString($text.DayFormat, $invariant)
    if (-not $NoWeekday) { $day = "$($text.Days[[int]$date.DayOfWeek]) $day" }
    return $day.Replace(' ', [string][char]0xA0)
}

function Format-Preview([hashtable]$release, [hashtable]$text, [switch]$NoWeekday) {
    $from = Format-Day $release.PreviewFrom $text -NoWeekday:$NoWeekday
    if ($release.PreviewTo -eq $release.PreviewFrom) { return $from }
    return "$from$([char]0xA0)– $(Format-Day $release.PreviewTo $text -NoWeekday:$NoWeekday)"
}

# The next release on its way from Preview to Prod.
function Get-NextRelease([hashtable]$text) {
    $next = $releases[0]
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.AddRange([string[]]@(
        "## $($text.Next): $(Format-Month $next.Month $text)", '', '<ol class="tc-route" role="list">'))
    # Preview and the RC are marked as reached once environments.yml says so; Prod never is, because then the
    # calendar starts with the version after it.
    $month = $next.Month.ToString('yyyy-MM', $invariant)
    $stops = @(
        @('preview', 'Preview', (Format-Preview $next $text), ''),
        @('rc', 'RC', (Format-Day $next.Rc.Date $text), $text.Evening),
        @('prod', 'Prod', (Format-Day $next.Prod.Date $text), $text.Evening))
    foreach ($stop in $stops) {
        $detail = $stop[3]
        $reached = ''
        if ($stop[0] -in 'preview', 'rc' -and $environments[$stop[0]] -ge $month) { $reached = ' data-reached'; $detail = $text.Reached }
        if ($detail) { $detail = " <small>$detail</small>" }
        $lines.Add("<li data-stop=`"$($stop[0])`"$reached><span>$($stop[1])</span> <strong>$($stop[2])</strong>$detail</li>")
    }
    $lines.Add('</ol>')
    return $lines -join "`n"
}

# The planned dates as small calendar months, one quarter per row; a quarter that has already begun leaves the places
# of its past months empty. Hidden from screen readers, which get the table. Weekend days have the class "w": a narrow
# window leaves them out. generate-llms.ps1 removes the calendar from llms-full.txt (the table has the same dates).
function Get-Calendar([hashtable]$text) {
    $marks = @{}
    foreach ($release in $releases + $following) {
        # the key says so: Prod gets the version of the same month, RC and Preview the one of the next month
        $before = $release.Month.AddMonths(-1).ToString('yyyyMM')
        if ($release.Prod.Date.ToString('yyyyMM') -ne $release.Month.ToString('yyyyMM') -or
            (@($release.PreviewFrom, $release.PreviewTo, $release.Rc.Date) | Where-Object { $_.ToString('yyyyMM') -ne $before })) {
            Write-Warning "generate-release-notes-index: the key of the calendar does not fit the dates of $($release.Month.ToString('yyyy.MM', $invariant))."
        }
        $name = Format-Month $release.Month $text
        for ($day = $release.PreviewFrom; $day -le $release.PreviewTo; $day = $day.AddDays(1)) {
            $edge = @(if ($day -eq $release.PreviewFrom) { 'start' }; if ($day -eq $release.PreviewTo) { 'end' }) -join ' '
            if ($edge) { $edge = " data-edge=`"$edge`"" }
            $marks[$day] = " data-stage=`"preview`"$edge title=`"Preview: $name`""
        }
        $marks[$release.Rc.Date] = " data-stage=`"rc`" title=`"RC: $name`""
        $marks[$release.Prod.Date] = " data-stage=`"prod`" title=`"Prod: $name`""
    }

    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add('<ul class="tc-calendar-key">')
    foreach ($stage in 'prod', 'rc', 'preview') { $lines.Add("<li>$(Get-StageBadge $stage) $($text.Key[$stage])</li>") }
    $lines.AddRange([string[]]@('</ul>', '', '<div class="tc-calendar" aria-hidden="true">'))
    $weekdays = (1..6 + 0 | ForEach-Object { "<small>$($text.Days[$_].Substring(0, 2))</small>" }) -join ''
    $start = $releases[0].PreviewFrom
    $quarter = ''
    for ($month = [datetime]::new($start.Year, $start.Month, 1); $month -le $releases[-1].Month; $month = $month.AddMonths(1)) {
        $label = "<strong>$($month.Year) <span>Q$([math]::Ceiling($month.Month / 3))</span></strong>"
        if ($label -ne $quarter) { $lines.Add($label); $quarter = $label }
        $days = for ($day = $month; $day.Month -eq $month.Month; $day = $day.AddDays(1)) {
            $weekday = ([int]$day.DayOfWeek + 6) % 7 + 1   # 1 = Monday
            $class = if ($weekday -gt 5) { ' class="w"' } else { '' }
            $place = if ($day.Day -eq 1) { " style=`"grid-column: $weekday`"" } else { '' }
            "<i$class$place$($marks[$day])>$($day.Day)</i>"
        }
        # counted from the right, so that the place is the same with and without the column of the quarters
        $column = ($month.Month - 1) % 3 - 4
        $lines.Add("<div style=`"grid-column: $column`"><b>$($text.Months[$month.Month - 1])</b>$weekdays$($days -join '')</div>")
    }
    $lines.Add('</div>')
    return $lines -join "`n"
}

# The calendar, and below it the table with the dates of all versions, closed at first.
# $folder: the month pages, to link the ones that exist (Test-MonthPage).
function Get-PlannedDates([string]$folder, [hashtable]$text) {
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.AddRange([string[]]@(
        (Get-Calendar $text), ''
        '<details class="tc-release-dates">', "<summary>$($text.AsTable)</summary>", ''
        "| $($text.Version) | $(Get-StageBadge 'prod') <small>$($text.ShortEvening)</small> | $(Get-StageBadge 'rc') <small>$($text.ShortEvening)</small> | $(Get-StageBadge 'preview') <small>$($text.InPeriod)</small> |"
        '|---|---|---|---|'))

    foreach ($release in $releases) {
        $label = Format-Month $release.Month $text
        $page = "$($release.Month.ToString('yyyy-MM', $invariant)).md"
        if (Test-MonthPage $folder $page) { $label = "[$label]($($text.LinkPrefix)$page)" }
        $cells = foreach ($planned in $release.Prod, $release.Rc) {
            $cell = Format-Day $planned.Date $text
            if ($planned.Holiday) {
                $cell += " <small>$($text.InsteadOf) $((Get-HolidayName $planned.Holiday)[$text.Language])</small>"
            }
            $cell
        }
        $lines.Add("| $label | $($cells[0]) | $($cells[1]) | $(Format-Preview $release $text -NoWeekday) |")
    }
    $lines.AddRange([string[]]@('', '</details>'))
    return $lines -join "`n"
}

$holidays = @{}
$exceptions = Read-ReleaseDates (Join-Path $repoRoot "doc\release-notes\release-dates.yml")
$inProd = [datetime]::ParseExact("$($environments.prod)-01", 'yyyy-MM-dd', $invariant)
$last = $inProd.AddMonths(12)
$last = $last.AddMonths(2 - ($last.Month - 1) % 3)   # the last month of its quarter
$releases = @(for ($month = $inProd.AddMonths(1); $month -le $last; $month = $month.AddMonths(1)) { Get-Release $month })
$following = Get-Release $last.AddMonths(1)   # Preview and RC get it in the last month of the calendar

$calendarText = @{
    en = @{
        Language    = 'en'
        Next        = 'Next Release'
        Reached     = 'reached'
        Evening     = 'in the evening'
        Version     = 'Version'
        Year        = 'Year'
        AsTable     = 'All dates as a table'
        Key         = @{
            prod    = "this month's version, in the evening"
            rc      = "next month's version, in the evening"
            preview = "next month's version, on one of these days"
        }
        ShortEvening = 'evening'
        InPeriod    = 'period'
        InsteadOf   = 'instead of'
        LinkPrefix  = ''
        Days        = 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'
        DayFormat   = 'd MMM'
        Months      = 'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'
    }
    de = @{
        Language    = 'de'
        Next        = 'Nächstes Release'
        Reached     = 'erreicht'
        Evening     = 'abends'
        Version     = 'Version'
        Year        = 'Jahr'
        AsTable     = 'Alle Termine als Tabelle'
        Key         = @{
            prod    = 'Version dieses Monats, abends'
            rc      = 'Version des nächsten Monats, abends'
            preview = 'Version des nächsten Monats, an einem dieser Tage'
        }
        ShortEvening = 'abends'
        InPeriod    = 'im Zeitraum'
        InsteadOf   = 'statt'
        LinkPrefix  = '~/doc/release-notes/'
        Days        = 'So', 'Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa'
        DayFormat   = 'dd.MM.'
        Months      = 'Januar', 'Februar', 'März', 'April', 'Mai', 'Juni', 'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember'
    }
}
