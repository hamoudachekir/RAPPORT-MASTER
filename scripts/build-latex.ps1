# Build main.tex without touching a locked main.pdf in the project root.
# Output goes to build/main.pdf (LaTeX Workshop outDir).
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$build = Join-Path $root 'build'
New-Item -ItemType Directory -Force -Path $build | Out-Null

# If a previous build PDF is locked in build/, rename it so pdflatex can write a new one.
$pdf = Join-Path $build 'main.pdf'
if (Test-Path -LiteralPath $pdf) {
    $bak = Join-Path $build ("main.locked-{0}.pdf" -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
    try {
        Rename-Item -LiteralPath $pdf -NewName ([IO.Path]::GetFileName($bak)) -ErrorAction Stop
        Write-Host "Renamed locked build PDF -> $bak"
    } catch {
        # Last resort: compile under a temp jobname, then copy.
        Write-Host "build/main.pdf locked; compiling to main_tmp then copying."
        & latexmk -pdf -interaction=nonstopmode -file-line-error -synctex=1 -jobname=main_tmp -output-directory=build main.tex
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
        $tmp = Join-Path $build 'main_tmp.pdf'
        Copy-Item -Force $tmp $pdf -ErrorAction SilentlyContinue
        if (-not (Test-Path $pdf)) {
            Copy-Item -Force $tmp (Join-Path $root 'main_build.pdf')
            Write-Host "Viewer lock: open build/main_tmp.pdf or main_build.pdf"
        }
        # Also try to refresh root main.pdf for convenience
        Copy-Item -Force $tmp (Join-Path $root 'main.pdf') -ErrorAction SilentlyContinue
        exit 0
    }
}

Get-ChildItem -LiteralPath $build -Filter 'main.locked-*.pdf' -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending |
    Select-Object -Skip 3 |
    Remove-Item -Force -ErrorAction SilentlyContinue

& latexmk -pdf -interaction=nonstopmode -file-line-error -synctex=1 -output-directory=build main.tex
$code = $LASTEXITCODE
if ($code -ne 0) { exit $code }

# Best-effort sync to root (ignored if Cursor still locks main.pdf)
$built = Join-Path $build 'main.pdf'
Copy-Item -Force $built (Join-Path $root 'main_build.pdf') -ErrorAction SilentlyContinue
try {
    Copy-Item -Force $built (Join-Path $root 'main.pdf') -ErrorAction Stop
} catch {
    Write-Host "Note: root main.pdf is open/locked - use build/main.pdf (LaTeX Workshop outDir)."
}

Write-Host "PDF ready: build/main.pdf"
exit 0
