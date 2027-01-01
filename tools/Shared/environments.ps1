# Reads doc/release-notes/environments.yml for the release notes generator.
# Dot-source it after toc.ps1 (Remove-Quotes): . (Join-Path $PSScriptRoot "..\Shared\environments.ps1")

# The environments of every product, in the order a version moves through them.
$productStages = [ordered]@{
    web      = 'dev', 'preview', 'rc', 'prod'
    sidekick = 'preview', 'prod'
    desktop  = 'dev', 'preview', 'prod'
}

# environments.yml: product -> stage -> month in the form of the page names ("2027-01"). A line without a product is the
# web client.
function Read-Environments([string]$path) {
    $result = @{}
    foreach ($product in $productStages.Keys) { $result[$product] = @{} }
    foreach ($line in (Get-Content -LiteralPath $path -Encoding UTF8)) {
        if ($line -match '^\s*(#|$)') { continue }
        if ($line -notmatch '^(?:(SIDEKICK|DESKTOP) )?(DEV|PREVIEW|RC|PROD):\s*(\S+)\s*$') { throw "${path}: cannot read the line '$line'." }
        $product = if ($Matches[1]) { $Matches[1].ToLowerInvariant() } else { 'web' }
        $stage = $Matches[2].ToLowerInvariant()
        $name = $line.Substring(0, $line.IndexOf(':'))
        $version = Remove-Quotes $Matches[3]
        if ($productStages[$product] -notcontains $stage) { throw "${path}: there is no environment '$name'." }
        if ($version -notmatch '^\d{4}\.(0[1-9]|1[0-2])$') { throw "${path}: '$version' is not a version like 2027.01." }
        if ($result[$product].ContainsKey($stage)) { throw "${path}: $name is listed twice." }
        $result[$product][$stage] = $version.Replace('.', '-')
    }
    foreach ($product in $productStages.Keys) {
        $prefix = if ($product -eq 'web') { '' } else { "$($product.ToUpperInvariant()) " }
        $previous = $null
        foreach ($stage in $productStages[$product]) {
            $name = $prefix + $stage.ToUpperInvariant()
            if (-not $result[$product].ContainsKey($stage)) { throw "${path}: $name is missing." }
            # A version moves from Dev to Prod, so no environment can have a newer one than the environment before it.
            # The generator relies on this order; a line that breaks it was forgotten or mistyped.
            if ($previous -and $result[$product][$stage] -gt $result[$product][$previous]) {
                throw "${path}: $name has a newer version than $prefix$($previous.ToUpperInvariant()). Was a line forgotten?"
            }
            $previous = $stage
        }
    }
    return $result
}
