$ErrorActionPreference = 'Stop'

function Assert-True {
    param(
        [bool]$Condition,
        [string]$Message
    )

    if (-not $Condition) {
        throw $Message
    }
}

$projectRoot = Split-Path -Parent $PSScriptRoot
$requiredFiles = @(
    'index.html',
    'css/style.css',
    'js/main.js',
    'images/personal-photo.jpg',
    'README.md'
)

foreach ($relativePath in $requiredFiles) {
    $absolutePath = Join-Path $projectRoot $relativePath
    Assert-True (Test-Path -LiteralPath $absolutePath) "Missing required file: $relativePath"
}

$html = Get-Content -Raw -LiteralPath (Join-Path $projectRoot 'index.html')
$css = Get-Content -Raw -LiteralPath (Join-Path $projectRoot 'css/style.css')
$js = Get-Content -Raw -LiteralPath (Join-Path $projectRoot 'js/main.js')
$plainText = [regex]::Replace($html, '<[^>]+>', ' ')
$plainText = [regex]::Replace($plainText, '\s+', ' ')

Assert-True ($html -match '<meta\s+name="viewport"') 'Missing responsive viewport meta tag.'
Assert-True ($html -match '<header') 'Missing semantic header.'
Assert-True ($html -match '<main') 'Missing semantic main landmark.'
Assert-True ($html -match '<footer') 'Missing semantic footer.'
Assert-True ($html -match 'images/personal-photo\.jpg') 'Hero does not reference the approved photo.'
Assert-True ($plainText -match 'Building Businesses,\s*Sharing Experiences,\s*Creating a Better Future') 'Hero headline is missing.'
Assert-True ($plainText -match 'A Decade in Global Trade') 'About preview is missing.'
Assert-True ($plainText -match 'What I Care About') 'Values section is missing.'
Assert-True ($plainText -match 'Latest Stories') 'Stories preview is missing.'
Assert-True ($html -match 'aria-controls="primary-navigation"') 'Mobile navigation control is missing.'
Assert-True ($html -match 'aria-expanded="false"') 'Mobile navigation control needs an initial collapsed state.'
Assert-True (($html | Select-String -Pattern '<article' -AllMatches).Matches.Count -ge 6) 'Expected at least six article cards.'
Assert-True ($css -match '@media\s*\(max-width:\s*760px\)') 'Mobile breakpoint is missing.'
Assert-True ($css -match 'prefers-reduced-motion:\s*reduce') 'Reduced-motion handling is missing.'
Assert-True ($css -match ':focus-visible') 'Visible keyboard focus styling is missing.'
Assert-True ($js -match 'aria-expanded') 'Menu script does not update expanded state.'
Assert-True ($js -match 'Escape') 'Menu script does not support the Escape key.'

Write-Output 'PASS: Sven Yang homepage contract validated.'
