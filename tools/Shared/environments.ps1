# Reads doc/release-notes/environments.yml for the release notes generator.
# Dot-source it after toc.ps1 (Remove-Quotes): . (Join-Path $PSScriptRoot "..\Shared\environments.ps1")

# environments.yml: stage -> month in the form of the page names ("2027-01").
function Read-Environments([string]$path) {
    $result = @{}
    foreach ($line in (Get-Content -LiteralPath $path -Encoding UTF8)) {
        if ($line -match '^\s*(#|$)') { continue }
        if ($line -notmatch '^(DEV|PREVIEW|RC|PROD):\s*(\S+)\s*$') { throw "${path}: cannot read the line '$line'." }
        $stage = $Matches[1].ToLowerInvariant()
        $version = Remove-Quotes $Matches[2]
        if ($version -notmatch '^\d{4}\.(0[1-9]|1[0-2])$') { throw "${path}: '$version' is not a version like 2027.01." }
        if ($result.ContainsKey($stage)) { throw "${path}: $($stage.ToUpperInvariant()) is listed twice." }
        $result[$stage] = $version.Replace('.', '-')
    }
    foreach ($stage in 'dev', 'preview', 'rc', 'prod') {
        if (-not $result.ContainsKey($stage)) { throw "${path}: $($stage.ToUpperInvariant()) is missing." }
    }
    # A version moves from Dev to Prod, so no environment can have a newer one than the environment before it.
    # The generator relies on this order; a line that breaks it was forgotten or mistyped.
    if ($result.prod -gt $result.rc -or $result.rc -gt $result.preview -or $result.preview -gt $result.dev) {
        throw "${path}: the versions are not in the order PROD, RC, PREVIEW, DEV (oldest first). Was a line forgotten?"
    }
    return $result
}
