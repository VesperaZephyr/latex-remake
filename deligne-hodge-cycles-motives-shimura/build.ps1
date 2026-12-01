# Run from any directory. The project directory is determined by the script path.
param([switch] $Smoke)
$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $PSScriptRoot
try {
    $buildDir = Join-Path $PSScriptRoot 'build'
    New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
    $common = @('-xelatex', '-interaction=nonstopmode', '-halt-on-error',
        '-file-line-error', '-no-shell-escape', '-outdir=build')
    if ($Smoke) {
        $wrapper = Join-Path $buildDir 'smoke.tex'
        '\def\DeligneSmoke{1}\input{main.tex}' | Set-Content -Encoding utf8NoBOM -LiteralPath $wrapper
        & latexmk @common '-jobname=smoke' 'build/smoke.tex'
    } else {
        & latexmk @common 'main.tex'
    }
    if ($LASTEXITCODE -ne 0) {
        throw "latexmk exited with status $LASTEXITCODE. See the log under build."
    }
} finally {
    Pop-Location
}
