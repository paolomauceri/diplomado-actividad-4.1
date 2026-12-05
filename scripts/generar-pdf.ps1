# Junta todos los Markdown de documentos/ y genera manual-buenas-practicas.pdf
# Requisitos: Node.js (para npx) y Microsoft Edge.
# Uso, desde la raiz del repo:
#   powershell -ExecutionPolicy Bypass -File scripts\generar-pdf.ps1

$ErrorActionPreference = 'Stop'

$raiz = Split-Path $PSScriptRoot -Parent
$docs = Join-Path $raiz 'documentos'
$md   = Join-Path $docs '_manual.md'
$html = Join-Path $docs '_manual.html'
$pdf  = Join-Path $raiz 'manual-buenas-practicas.pdf'
$utf8 = New-Object System.Text.UTF8Encoding $false

# 1. Unir las secciones en orden (00-, 01-, 02-, ...)
$partes = Get-ChildItem (Join-Path $docs '*.md') |
    Where-Object { $_.Name -notlike '_*' } |
    Sort-Object Name |
    ForEach-Object { [IO.File]::ReadAllText($_.FullName, $utf8) }
$salto = "`n`n<div class=""salto""></div>`n`n"
[IO.File]::WriteAllText($md, ($partes -join $salto), $utf8)

# 2. Markdown -> HTML
& npx --yes marked --gfm -i $md -o $html
if ($LASTEXITCODE -ne 0) { throw 'Fallo la conversion a HTML (revisa que Node.js este instalado).' }

$estilo = @'
<style>
  @page {
    size: A4; margin: 2.5cm;
    @bottom-center { content: counter(page); font-family: 'Segoe UI', Arial, sans-serif; font-size: 10pt; color: #555; }
  }
  @page :first { @bottom-center { content: none; } }
  /* Portada: el titulo y los datos que van antes de la Introduccion */
  body > h1:first-child { font-size: 28pt; text-align: center; margin-top: 7cm; margin-bottom: 1.5cm; }
  body > h1:first-child + p,
  body > h1:first-child + p + p,
  body > h1:first-child + p + p + p { text-align: center; font-size: 13pt; }
  body > h2:first-of-type { page-break-before: always; }
  a { color: #0b57d0; }
  body { font-family: Georgia, 'Times New Roman', serif; font-size: 12pt; line-height: 1.5; color: #111; }
  h1, h2, h3 { font-family: 'Segoe UI', Arial, sans-serif; line-height: 1.25; }
  h1 { font-size: 22pt; margin-top: 0; }
  h2 { font-size: 15pt; margin-top: 1.4em; }
  h3 { font-size: 12.5pt; }
  h2, h3 { page-break-after: avoid; }
  table { border-collapse: collapse; width: 100%; margin: 1em 0; font-size: 10.5pt; page-break-inside: avoid; }
  th, td { border: 1px solid #999; padding: 5px 8px; text-align: left; vertical-align: top; }
  th { background: #eee; }
  code { font-family: Consolas, monospace; font-size: 10pt; background: #f2f2f2; padding: 1px 3px; }
  pre { background: #f2f2f2; padding: 8px 10px; white-space: pre-wrap; page-break-inside: avoid; }
  pre code { padding: 0; }
  blockquote { margin: 1em 0 1em 1.2cm; color: #333; }
  img { max-width: 100%; }
  li { list-style-position: outside; }
  .salto { page-break-after: always; }
</style>
'@

$cuerpo = [IO.File]::ReadAllText($html, $utf8)
$pagina = "<!doctype html><html lang=""es""><head><meta charset=""utf-8""><title>Manual de buenas practicas</title>$estilo</head><body>$cuerpo</body></html>"
[IO.File]::WriteAllText($html, $pagina, $utf8)

# 3. HTML -> PDF con Edge
$edge = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw 'No se encontro Microsoft Edge.' }

if (Test-Path $pdf) { Remove-Item $pdf }
$url = ([Uri]$html).AbsoluteUri
$argumentos = "--headless --disable-gpu --no-pdf-header-footer --print-to-pdf=""$pdf"" ""$url"""
Start-Process -FilePath $edge -ArgumentList $argumentos -Wait

Remove-Item $md, $html
if (-not (Test-Path $pdf)) { throw 'Edge no genero el PDF.' }
Write-Host "PDF generado: $pdf"
