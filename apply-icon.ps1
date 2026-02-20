# 🎨 Скрипт для применения пользовательской иконки
# Использование: powershell -ExecutionPolicy Bypass -File apply-icon.ps1

param(
    [string]$IconPath = ""
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  MakTraher Icon Installer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Проверка параметров
if ([string]::IsNullOrEmpty($IconPath)) {
    $IconPath = "C:\Users\Admin\Downloads\photo_2026-02-20_16-04-56_imgupscaler.ai_Общее_16K.jpg"
}

# Проверка файла
if (-not (Test-Path $IconPath)) {
    Write-Host "❌ Иконка не найдена: $IconPath" -ForegroundColor Red
    Write-Host ""
    Write-Host "Укажите путь к иконке:" -ForegroundColor Yellow
    Write-Host "  .\apply-icon.ps1 -IconPath 'C:\path\to\icon.png'" -ForegroundColor White
    exit 1
}

Write-Host "✓ Иконка найдена: $IconPath" -ForegroundColor Green
Write-Host ""

# Путь к проекту
$projectPath = "v2rayNG-master/V2rayNG/app/src/main/res/drawable"
$iconDest = Join-Path $projectPath "maktraher_icon.jpg"

# Копирование иконки
Write-Host "[1/3] Копирование иконки..." -ForegroundColor Yellow
Copy-Item $IconPath -Destination $iconDest -Force
Write-Host "✓ Иконка скопирована в: $iconDest" -ForegroundColor Green

# Обновление foreground drawable
Write-Host ""
Write-Host "[2/3] Обновление иконок..." -ForegroundColor Yellow

$foregroundXml = @"
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp">
    <bitmap
        android:src="@drawable/maktraher_icon"
        android:gravity="center" />
</vector>
"@

# Обновление всех foreground XML файлов
$mipmapDirs = @(
    "drawable",
    "mipmap-mdpi",
    "mipmap-hdpi",
    "mipmap-xhdpi",
    "mipmap-xxhdpi",
    "mipmap-xxxhdpi"
)

foreach ($dir in $mipmapDirs) {
    $path = "v2rayNG-master/V2rayNG/app/src/main/res/$dir/ic_launcher_foreground.xml"
    if (Test-Path $path) {
        Set-Content -Path $path -Value $foregroundXml -Encoding UTF8
        Write-Host "✓ Обновлён: $dir/ic_launcher_foreground.xml" -ForegroundColor Green
    }
}

# Обновление adaptive icon files
Write-Host ""
Write-Host "[3/3] Обновление adaptive icons..." -ForegroundColor Yellow

$adaptiveXml = @"
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
    <monochrome android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>
"@

$adaptiveDirs = @("mipmap-anydpi-v26")
foreach ($dir in $adaptiveDirs) {
    $path = "v2rayNG-master/V2rayNG/app/src/main/res/$dir/ic_launcher.xml"
    if (Test-Path $path) {
        Set-Content -Path $path -Value $adaptiveXml -Encoding UTF8
        Write-Host "✓ Обновлён: $dir/ic_launcher.xml" -ForegroundColor Green
    }

    $pathRound = "v2rayNG-master/V2rayNG/app/src/main/res/$dir/ic_launcher_round.xml"
    if (Test-Path $pathRound) {
        Set-Content -Path $pathRound -Value $adaptiveXml -Encoding UTF8
        Write-Host "✓ Обновлён: $dir/ic_launcher_round.xml" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Иконка успешно установлена! 🎉" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Следующие шаги:" -ForegroundColor Yellow
Write-Host "1. Соберите APK: .\build-apk.ps1" -ForegroundColor White
Write-Host "2. Или в Android Studio: Build → Build APK(s)" -ForegroundColor White
Write-Host "3. Установите на устройство для проверки" -ForegroundColor White
Write-Host ""
Write-Host "Примечание:" -ForegroundColor Yellow
Write-Host "- Иконка будет масштабирована автоматически" -ForegroundColor White
Write-Host "- Для лучшего качества используйте PNG 512×512+" -ForegroundColor White
Write-Host ""
