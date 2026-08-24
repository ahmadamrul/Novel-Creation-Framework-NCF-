# init_novel.ps1 — Mulai novel baru dari NCF
# Pakai: .\init_novel.ps1 <nama_novel> [direktori_target]
# Contoh: .\init_novel.ps1 Ravenrock D:\Novels

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$NovelName,

    [Parameter(Mandatory = $false, Position = 1)]
    [string]$TargetDir = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'

# Direktori framework = tempat skrip ini berada
$FrameworkDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Cek struktur framework
if (-not (Test-Path (Join-Path $FrameworkDir 'SYSTEM'))) {
    Write-Host "Error: SYSTEM/ tidak ditemukan di $FrameworkDir" -ForegroundColor Red
    Write-Host "Skrip ini harus dijalankan dari root repo NCF."
    exit 1
}
if (-not (Test-Path (Join-Path $FrameworkDir 'TEMPLATE'))) {
    Write-Host "Error: TEMPLATE/ tidak ditemukan di $FrameworkDir" -ForegroundColor Red
    exit 1
}

$NovelPath = Join-Path $TargetDir $NovelName

# Cek target belum ada
if (Test-Path $NovelPath) {
    Write-Host "Error: $NovelPath sudah ada. Batal." -ForegroundColor Red
    exit 1
}

Write-Host "Membuat novel '$NovelName' di $TargetDir ..."

# 1. Copy TEMPLATE
Copy-Item -Recurse (Join-Path $FrameworkDir 'TEMPLATE') $NovelPath

# 2. Copy SYSTEM ke 00_SYSTEM/
$SystemSource = Join-Path (Join-Path $FrameworkDir 'SYSTEM') '*'
$SystemDest = Join-Path $NovelPath '00_SYSTEM'
Copy-Item -Recurse -Force $SystemSource $SystemDest

# 3. Init git
Push-Location $NovelPath
try {
    git init --quiet
    git add -A

    # Ambil versi framework
    $Version = 'unknown'
    $VersionFile = Join-Path $NovelPath '00_SYSTEM\VERSION.md'
    if (Test-Path $VersionFile) {
        $Match = Select-String -Path $VersionFile -Pattern 'NCF\s*:\s*(v\d+\.\d+\.\d+)' | Select-Object -First 1
        if ($Match) {
            $Version = $Match.Matches[0].Groups[1].Value
        }
    }

    git commit --quiet -m "init novel '$NovelName' dari NCF $Version"
}
finally {
    Pop-Location
}

Write-Host ""
Write-Host "✓ Selesai." -ForegroundColor Green
Write-Host ""
Write-Host "Lokasi novel: $NovelPath"
Write-Host "Framework   : NCF $Version"
Write-Host ""
Write-Host "Langkah berikutnya:"
Write-Host "  1. cd `"$NovelPath`""
Write-Host "  2. Buka di Claude Code atau editor pilihan"
Write-Host "  3. Ke AI, bilang: `"Baca 00_SYSTEM/START.md lalu ikuti prosedurnya.`""
