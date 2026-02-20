# 🚀 Скрипт для быстрой сборки APK MakTraher
# Использование: powershell -ExecutionPolicy Bypass -File build-apk.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  MakTraher APK Build Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Настройка переменных окружения
Write-Host "[1/5] Setting up environment..." -ForegroundColor Yellow

# Проверка JAVA_HOME
if ($env:JAVA_HOME) {
    Write-Host "  ✓ JAVA_HOME: $env:JAVA_HOME" -ForegroundColor Green
} else {
    # Попытка найти Java в стандартных местах
    $javaPaths = @(
        "C:\Program Files\Android\Android Studio\jbr",
        "C:\Program Files\Eclipse Adoptium\jdk-*",
        "C:\Program Files\Java\jdk-*"
    )
    foreach ($path in $javaPaths) {
        $found = Get-ChildItem $path -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($found) {
            $env:JAVA_HOME = $found.FullName
            Write-Host "  ✓ JAVA_HOME: $env:JAVA_HOME" -ForegroundColor Green
            break
        }
    }
}

# Проверка ANDROID_HOME
if ($env:ANDROID_HOME) {
    Write-Host "  ✓ ANDROID_HOME: $env:ANDROID_HOME" -ForegroundColor Green
} else {
    # Попытка найти Android SDK в стандартных местах
    $sdkPaths = @(
        "$env:LOCALAPPDATA\Android\Sdk",
        "C:\Users\$env:USERNAME\AppData\Local\Android\Sdk",
        "C:\Android\Sdk"
    )
    foreach ($path in $sdkPaths) {
        if (Test-Path $path) {
            $env:ANDROID_HOME = $path
            Write-Host "  ✓ ANDROID_HOME: $env:ANDROID_HOME" -ForegroundColor Green
            break
        }
    }
}

# Обновление PATH
$env:PATH = "$env:ANDROID_HOME\cmdline-tools\latest\bin;$env:ANDROID_HOME\platform-tools;$env:JAVA_HOME\bin;$env:PATH"

# Проверка необходимых инструментов
Write-Host ""
Write-Host "[2/5] Checking required tools..." -ForegroundColor Yellow

# Проверка Java
try {
    $javaVersion = & java -version 2>&1 | Select-String -Pattern "version" | Select-Object -First 1
    Write-Host "  ✓ Java: $javaVersion" -ForegroundColor Green
} catch {
    Write-Host "  ✗ Java not found!" -ForegroundColor Red
    Write-Host "  Please install JDK 17+ from: https://adoptium.net/" -ForegroundColor Yellow
    exit 1
}

# Проверка Android SDK
if (Test-Path "$env:ANDROID_HOME\platform-tools") {
    Write-Host "  ✓ Android SDK found" -ForegroundColor Green
} else {
    Write-Host "  ✗ Android SDK not found!" -ForegroundColor Red
    Write-Host "  Please install Android Studio from: https://developer.android.com/studio" -ForegroundColor Yellow
    exit 1
}

# Проверка Gradle
if (Test-Path ".\gradlew.bat") {
    Write-Host "  ✓ Gradle wrapper found" -ForegroundColor Green
} else {
    Write-Host "  ✗ Gradle wrapper not found!" -ForegroundColor Red
    Write-Host "  Please run this script from V2rayNG directory" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "[3/5] Cleaning previous builds..." -ForegroundColor Yellow
& .\gradlew.bat clean 2>&1 | Out-Null
Write-Host "  ✓ Clean completed" -ForegroundColor Green

Write-Host ""
Write-Host "[4/5] Building APK (this may take 5-10 minutes)..." -ForegroundColor Yellow
& .\gradlew.bat assembleDebug 2>&1 | Tee-Object -FilePath build.log | Select-String -Pattern "BUILD|error|Error|ERROR|FAILED|success|SUCCESS"

# Проверка результата
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "[5/5] Build completed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "  APK Location:" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""

    $apkPath = "app\build\outputs\apk\debug\app-debug.apk"
    if (Test-Path $apkPath) {
        $apkInfo = Get-Item $apkPath
        Write-Host "  File: $apkPath" -ForegroundColor Green
        Write-Host "  Size: $([math]::Round($apkInfo.Length / 1MB, 2)) MB" -ForegroundColor Green
        Write-Host ""
        Write-Host "  To install on device:" -ForegroundColor Yellow
        Write-Host "  adb install $apkPath" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host "  ✗ APK file not found!" -ForegroundColor Red
    }

    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "  MakTraher APK Ready! 🎉" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  Build failed!" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Check build.log for details" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "  1. Android SDK not installed" -ForegroundColor White
    Write-Host "  2. JDK version not compatible" -ForegroundColor White
    Write-Host "  3. Network issues (Gradle dependencies)" -ForegroundColor White
    Write-Host ""
    Write-Host "For detailed instructions, see: СБОРКА_MAKTRAHER.md" -ForegroundColor Yellow
    exit 1
}
