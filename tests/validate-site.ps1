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
    'images/family-photo-red.jpg',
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
Assert-True ($html -match 'images/personal-photo\.jpg') 'Hero does not reference the approved photo.'
Assert-True ($html -match 'images/family-photo-red\.jpg') 'About section does not reference the second approved photo.'
Assert-True ($plainText -match 'Building Businesses,\s*Sharing Experiences,\s*Creating a Better Future') 'Hero headline is missing.'
Assert-True ($plainText -match 'A Decade in Global Trade') 'About preview is missing.'
Assert-True (($html | Select-String -Pattern '<section' -AllMatches).Matches.Count -eq 2) 'Homepage must contain exactly two sections.'
Assert-True (($html | Select-String -Pattern '<img' -AllMatches).Matches.Count -eq 2) 'Homepage must contain exactly two content images.'
Assert-True (-not ($html -match '<footer')) 'Footer must be removed.'
Assert-True (-not ($plainText -match 'What I Care About|Latest Stories')) 'Content below the second section must be removed.'
$navigation = [regex]::Match($html, '<nav[^>]*>(.*?)</nav>', 'Singleline').Groups[1].Value
Assert-True (($navigation | Select-String -Pattern '<a' -AllMatches).Matches.Count -eq 1) 'Navigation must contain only one link.'
Assert-True ($navigation -match '>Home</a>') 'The remaining navigation link must be Home.'
Assert-True ($css -match '\.about-photo') 'Second-photo layout styling is missing.'
Assert-True ($css -match '@media\s*\(max-width:\s*760px\)') 'Mobile breakpoint is missing.'
Assert-True ($css -match 'prefers-reduced-motion:\s*reduce') 'Reduced-motion handling is missing.'
Assert-True ($css -match ':focus-visible') 'Visible keyboard focus styling is missing.'
Assert-True (-not ($js -match 'menuToggle|aria-expanded|Escape')) 'Removed navigation behavior must not remain in JavaScript.'

Write-Output 'PASS: Sven Yang homepage contract validated.'
