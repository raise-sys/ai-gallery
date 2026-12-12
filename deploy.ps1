# AI Gallery 更新用スクリプト
# 使い方: 作品を media\ に追加し data.json に1件足したら、このフォルダで  .\deploy.ps1  を実行
param([string]$Message = "")
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

# data.json の書式チェック（壊れた JSON を上げないため）
try { $null = Get-Content .\data.json -Raw -Encoding UTF8 | ConvertFrom-Json }
catch { throw "data.json の形式が壊れています: $_" }

git add -A
$changes = git status --porcelain
if (-not $changes) { Write-Host "変更はありません。"; exit 0 }
if (-not $Message) { $Message = "Update AI Gallery " + (Get-Date -Format "yyyy-MM-dd HH:mm") }
git commit -m $Message
git push origin main
Write-Host ""
Write-Host "Push しました。1〜2分後に反映されます: https://raise-sys.github.io/ai-gallery/"
