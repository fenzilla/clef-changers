# Builds index.html (a standalone web page) from clef-changers.html (the Claude artifact source).
# Run after editing clef-changers.html:  ./build.ps1
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Get-Content -Raw -Encoding UTF8 (Join-Path $here 'clef-changers.html')
$head = '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px system-ui,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style></head><body>'
$out = "$head`n<!-- Generated from clef-changers.html by build.ps1. Edit that file, not this one. -->`n$src`n</body></html>`n"
[IO.File]::WriteAllText((Join-Path $here 'index.html'), $out, (New-Object System.Text.UTF8Encoding $false))
Write-Output 'Wrote index.html'
