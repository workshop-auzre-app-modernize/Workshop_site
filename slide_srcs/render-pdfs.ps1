param(
    [ValidateNotNullOrEmpty()]
    [string] $CjkFont
)

$ErrorActionPreference = 'Stop'

$destination = [IO.Path]::Combine((Split-Path -Parent $PSScriptRoot), 'workshop_website', 'resources', 'pdfs')
$staging = Join-Path '.quarto' 'pdf'
$renderOptions = @('--to', 'pdf', '--output-dir', $staging)
if ($CjkFont) {
    $renderOptions += @('-M', "CJKmainfont:$CjkFont")
}
$pdfs = [ordered]@{}

foreach ($day in 'day1', 'day2', 'day3') {
    $project = Join-Path $PSScriptRoot $day
    $source = Join-Path $project 'index.qmd'
    $pdf = Join-Path $project (Join-Path $staging 'index.pdf')

    if (Test-Path -LiteralPath $pdf -PathType Leaf) {
        Remove-Item -LiteralPath $pdf
    }

    Write-Host "Rendering $source"
    quarto render $source @renderOptions
    if ($LASTEXITCODE -ne 0) {
        throw "Quarto failed to render $source (exit code $LASTEXITCODE)."
    }
    if (!(Test-Path -LiteralPath $pdf -PathType Leaf) -or (Get-Item -LiteralPath $pdf).Length -eq 0) {
        throw "Quarto did not produce a non-empty PDF at $pdf."
    }
    $pdfs["$day.pdf"] = $pdf
}

New-Item -ItemType Directory -Path $destination -Force | Out-Null
foreach ($name in $pdfs.Keys) {
    $target = Join-Path $destination $name
    Move-Item -LiteralPath $pdfs[$name] -Destination $target -Force
    Write-Host "Updated $target"
}
