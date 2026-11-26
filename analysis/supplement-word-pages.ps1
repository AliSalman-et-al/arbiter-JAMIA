# Word paginates a read-only copy; the build writes just the cached field values.
param([string] $DocumentPath, [string] $PageMap)
$ErrorActionPreference = 'Stop'
$word = New-Object -ComObject Word.Application
try {
    $word.DisplayAlerts = 0
    $word.AutomationSecurity = 3
    $word.Options.UpdateLinksAtOpen = $false
    $document = $word.Documents.Open($DocumentPath, $false, $true)
    try {
        $document.Repaginate()
        $document.Bookmarks.ShowHidden = $true
        $pages = @{}
        foreach ($bookmark in $document.Bookmarks) {
            if ($bookmark.Name -like '_Toc*') {
                $range = $bookmark.Range
                $range.Collapse(1)
                $pages[$bookmark.Name] = $range.Information(1)
            }
        }
        $pages | ConvertTo-Json | Set-Content -LiteralPath $PageMap -Encoding utf8
    } finally {
        $document.Close(0)
    }
} finally {
    $word.Quit(0)
}
