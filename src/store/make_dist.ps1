# make_dist.ps1 - ViewerBy2nd の配る一式を作る（Store には送らない）
#
#   powershell -ExecutionPolicy Bypass -File src\store\make_dist.ps1 [-Compiler <actba64.exe>] [-OutDir <dir>]
#
# コンパイラーは -Compiler か環境変数 ACTBA64 で渡す（VERSIONINFO に対応した ActBa64。v0.3.9 より後）。
# 先に get_pdfium.ps1 で、src に pdfium.dll を置いておく。できるものは build\viewerby2nd に入る。

param(
    [string]$Compiler,
    [string]$OutDir
)

$ErrorActionPreference = "Stop"
$sample = Split-Path -Parent $PSScriptRoot
$repo = Split-Path -Parent $sample
if (-not $Compiler) { $Compiler = $env:ACTBA64 }
if (-not $Compiler) { Write-Host "-Compiler か環境変数 ACTBA64 で、actba64.exe を渡してください"; exit 2 }
if (-not $OutDir) { $OutDir = Join-Path $repo "build\viewerby2nd" }

$pdfium = Join-Path $sample "pdfium.dll"
foreach ($f in $Compiler, $pdfium) {
    if (-not (Test-Path -LiteralPath $f)) { Write-Host "ありません: $f"; exit 2 }
}

$licenses = Join-Path $sample "pdfium-licenses"
if (-not (Test-Path -LiteralPath $licenses)) { Write-Host "pdfium-licenses がありません。pdfium.dll を消して get_pdfium.ps1 をやり直してください"; exit 2 }

New-Item -ItemType Directory -Force -Path (Join-Path $OutDir "pdfium-licenses") | Out-Null
& $Compiler (Join-Path $sample "project1.abp") -o (Join-Path $OutDir "viewerby2nd.exe")
if ($LASTEXITCODE -ne 0) { Write-Host "ビルドに失敗しました"; exit 1 }

# 版の番号は 3 か所にある。食い違っていたら止める
$version = [regex]::Match((Get-Content -Raw -Encoding UTF8 (Join-Path $sample "Version.sbp")), 'APP_VERSION = "([\d.]+)"').Groups[1].Value + ".0"
$info = (Get-Item -LiteralPath (Join-Path $OutDir "viewerby2nd.exe")).VersionInfo
$manifest = [xml](Get-Content -Raw -Encoding UTF8 (Join-Path $sample "viewerby2nd.exe.manifest"))
$found = @($info.FileVersion, $info.ProductVersion, $info.FileVersionRaw.ToString(), $info.ProductVersionRaw.ToString(), $manifest.assembly.assemblyIdentity.version)
if (@($found | Where-Object { $_ -ne $version }).Count -gt 0) { Write-Host "版が Version.sbp（$version）と違います: $($found -join ' / ')"; exit 1 }

Copy-Item -LiteralPath $pdfium -Destination $OutDir -Force
Copy-Item -LiteralPath (Join-Path $sample "viewerby2nd.exe.manifest") -Destination $OutDir -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot "README.txt") -Destination $OutDir -Force
Copy-Item -LiteralPath (Join-Path $repo "LICENSE") -Destination (Join-Path $OutDir "LICENSE.txt") -Force
Get-ChildItem -LiteralPath $licenses -File | Copy-Item -Destination (Join-Path $OutDir "pdfium-licenses") -Force
Write-Host "できました: $OutDir"
exit 0
