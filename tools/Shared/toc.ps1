# Shared toc.yml reader for the generators (GenerateLlmsTxt, GenerateSiteIndex,
# GenerateReleaseNotesIndex). Dot-source it: . (Join-Path $PSScriptRoot "..\Shared\toc.ps1")
#
# doc/toc.yml has a regular structure ("- name:", "href:", "items:"); nesting is derived from
# indentation, so this needs no YAML module.

function Remove-Quotes([string]$value) {
    $value = $value.Trim()
    if ($value.Length -ge 2 -and (($value[0] -eq '"' -and $value[-1] -eq '"') -or ($value[0] -eq "'" -and $value[-1] -eq "'"))) {
        $value = $value.Substring(1, $value.Length - 2)
    }
    return $value
}

# Returns a root node; every node has Name, Href (or $null), Indent and Items (child nodes).
function Read-Toc([string]$tocPath) {
    $root = [pscustomobject]@{ Name = ""; Href = $null; Indent = -4; Items = [System.Collections.Generic.List[object]]::new() }
    $stack = [System.Collections.Generic.Stack[object]]::new()
    $stack.Push($root)
    $current = $null

    # -Encoding UTF8 everywhere: without it, Windows PowerShell decodes BOM-less files as ANSI.
    foreach ($line in (Get-Content -LiteralPath $tocPath -Encoding UTF8)) {
        if ($line -match '^(\s*)-\s+name:\s*(.+?)\s*$') {
            $indent = $Matches[1].Length
            $node = [pscustomobject]@{
                Name   = (Remove-Quotes $Matches[2])
                Href   = $null
                Indent = $indent
                Items  = [System.Collections.Generic.List[object]]::new()
            }
            while ($stack.Peek().Indent -ge $indent) { [void]$stack.Pop() }
            $stack.Peek().Items.Add($node)
            $stack.Push($node)
            $current = $node
        }
        elseif ($line -match '^(\s*)href:\s*(.+?)\s*$') {
            # "items:" lines carry no information; nesting is derived from indentation.
            if ($null -ne $current -and $Matches[1].Length -eq ($current.Indent + 2)) {
                $current.Href = (Remove-Quotes $Matches[2])
            }
        }
    }
    return $root
}

# All hrefs of a toc tree, depth first in navigation order.
function Get-TocHrefs($node) {
    foreach ($child in $node.Items) {
        if ($child.Href) { $child.Href }
        Get-TocHrefs $child
    }
}
