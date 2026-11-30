# Requires PowerShell 5+ and Flutter on PATH.
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$failed = @()

foreach ($pkg in @("music_score", "audio_dsp", "pitch_detection", "audio_capture", "score_following")) {
    Write-Host "==> packages/$pkg" -ForegroundColor Cyan
    Push-Location (Join-Path $root "packages/$pkg")
    try {
        dart pub get | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "pub get failed" }
        dart analyze --fatal-infos
        if ($LASTEXITCODE -ne 0) { throw "analyze failed" }
        dart test
        if ($LASTEXITCODE -ne 0) { throw "tests failed" }
    } catch {
        $failed += "packages/$pkg"
    } finally {
        Pop-Location
    }
}

Write-Host "==> app" -ForegroundColor Cyan
Push-Location (Join-Path $root "app")
try {
    flutter pub get | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "pub get failed" }
    flutter analyze --fatal-infos
    if ($LASTEXITCODE -ne 0) { throw "analyze failed" }
    flutter test
    if ($LASTEXITCODE -ne 0) { throw "tests failed" }
} catch {
    $failed += "app"
} finally {
    Pop-Location
}

if ($failed.Count -gt 0) {
    Write-Host "FAILED: $($failed -join ', ')" -ForegroundColor Red
    exit 1
}
Write-Host "All packages passed." -ForegroundColor Green
