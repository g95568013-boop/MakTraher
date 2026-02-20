# 🚀 Сборка APK MakTraher

## 📋 Требования

### Вариант А: Если есть Android Studio (рекомендуется)
- ✅ Android Studio (Hedgehog | 2023.1.1 или новее)
- ✅ JDK 17+ (входит в Android Studio)
- ✅ Android SDK API 24-36

### Вариант Б: Только Command Line Tools
- ✅ JDK 17+
- ✅ Android Command Line Tools
- ✅ Android SDK API 24-36

---

## 🎯 Быстрая сборка через Android Studio (5-10 минут)

### Шаг 1: Открыть проект
```
1. Запустите Android Studio
2. File → Open
3. Выберите папку: v2rayNG-master/V2rayNG
4. Подождите синхронизации Gradle (2-5 минут)
```

### Шаг 2: Настроить SDK (если нужно)
```
1. File → Settings → Appearance & Behavior → System Settings → Android SDK
2. Убедитесь, что установлены:
   - Android 14 (API 34) или новее
   - Android SDK Build-Tools 34.0.0
   - Android SDK Platform-Tools
3. Нажмите Apply
```

### Шаг 3: Собрать APK
```
Вариант 1: Debug APK (быстро, для тестирования)
- Build → Build Bundle(s)/APK(s) → Build APK(s)
- APK будет в: app/build/outputs/apk/debug/app-debug.apk

Вариант 2: Release APK (оптимизированный, для публикации)
- Build → Generate Signed Bundle / APK...
- Выберите APK
- Создайте новый keystore (или используйте существующий)
- APK будет в: app/build/outputs/apk/release/app-release.apk
```

### Шаг 4: Найти APK
```
1. После сборки появится уведомление: "locate"
2. Нажмите locate → откроется папка с APK
3. APK файл будет называться:
   - app-debug.apk (для debug)
   - app-release.apk (для release)
```

---

## 🛠️ Сборка через командную строку (2-5 минут)

### Шаг 1: Настроить переменные окружения
```powershell
# Windows PowerShell
$env:ANDROID_HOME = "C:\Users\$env:USERNAME\AppData\Local\Android\Sdk"
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
$env:PATH = "$env:ANDROID_HOME\cmdline-tools\latest\bin;$env:ANDROID_HOME\platform-tools;$env:JAVA_HOME\bin;$env:PATH"
```

### Шаг 2: Перейти в папку проекта
```powershell
cd v2rayNG-master/V2rayNG
```

### Шаг 3: Собрать Debug APK
```powershell
# Windows
.\gradlew.bat assembleDebug

# Linux/Mac
./gradlew assembleDebug
```

### Шаг 4: Найти APK
```
APK будет в: app/build/outputs/apk/debug/app-debug.apk
```

---

## 🎨 Что уже изменено в проекте

### ✅ Имя пакета
- Старый: `com.v2ray.ang`
- Новый: `com.maktraher.mobile`

### ✅ Название приложения
- Старый: "v2rayNG"
- Новый: "MakTraher"

### ✅ Цветовая схема (Apple дизайн)
- Primary: Apple Blue `#007AFF`
- Secondary: Apple Gray `#5E5E5E`
- Tertiary: Apple Green `#34C759`
- Background: White `#FFFFFF`
- Surface: Light Gray `#F2F2F7`
- Error: Apple Red `#FF3B30`

### ✅ Версия
- Version Code: 1
- Version Name: 1.0.0

---

## 🔧 Дополнительные настройки (опционально)

### Изменение иконок приложения
```
Путь: app/src/main/res/mipmap-*/

Замените файлы:
- ic_launcher.xml
- ic_launcher_round.xml
- ic_launcher_foreground.xml
- ic_launcher_background.xml

Размеры иконок:
- mipmap-mdpi: 48x48
- mipmap-hdpi: 72x72
- mipmap-xhdpi: 96x96
- mipmap-xxhdpi: 144x144
- mipmap-xxxhdpi: 192x192
```

### Изменение названий в UI
```
Путь: app/src/main/res/values/strings.xml

Примеры изменений:
- <string name="app_name">MakTraher</string>
- <string name="app_desc">VPN клиент MakTraher</string>
```

### Удаление лишних функций (опционально)
```
Для упрощения можно удалить:

1. Scanner (QR код):
   - app/src/main/java/com/maktraher/mobile/ui/ScScannerActivity.kt
   - app/src/main/java/com/maktraher/mobile/ui/ScannerFragment.kt

2. Подписка:
   - app/src/main/java/com/maktraher/mobile/ui/SubSettingActivity.kt

После удаления файлов нужно:
- Удалить записи в AndroidManifest.xml
- Удалить ссылки в navigation.xml
```

---

## 📦 Структура проекта после адаптации

```
v2rayNG-master/
├── V2rayNG/
│   ├── app/
│   │   ├── src/
│   │   │   ├── main/
│   │   │   │   ├── java/com/maktraher/mobile/  ✅ Новый пакет
│   │   │   │   ├── res/                         ✅ Обновлённые ресурсы
│   │   │   │   │   ├── values/
│   │   │   │   │   │   ├── colors.xml          ✅ Apple цвета
│   │   │   │   │   │   └── strings.xml         ✅ Название MakTraher
│   │   │   │   │   └── mipmap-*/               ⚠️ Иконки (нужно заменить)
│   │   │   │   └── AndroidManifest.xml          ✅ Обновлён
│   │   │   └── test/
│   │   │       └── java/com/maktraher/mobile/   ✅ Обновлённые тесты
│   │   ├── build.gradle.kts                     ✅ Обновлён
│   │   └── proguard-rules.pro
│   └── build.gradle.kts
├── AndroidLibXrayLite/                          ✅ Xray-core библиотека
└── README.md                                    ✅ Обновлён
```

---

## 🐛 Возможные проблемы и решения

### Ошибка: SDK not found
```
Решение:
1. File → Settings → Android SDK
2. Установите Android 14 (API 34)
3. Нажмите Apply
```

### Ошибка: JDK not found
```
Решение:
1. File → Settings → Build, Execution, Deployment → Build Tools → Gradle
2. Gradle JDK: выберите bundled JDK
3. Нажмите Apply
```

### Ошибка: Build failed
```
Решение:
1. File → Invalidate Caches / Restart
2. Invalidate and Restart
3. Повторите сборку
```

---

## 📱 Установка APK на устройство

### Через USB
```powershell
adb install app-debug.apk
```

### Через устройство
```
1. Скопируйте APK на устройство
2. Откройте файл через файловый менеджер
3. Разрешите установку из неизвестных источников
4. Установите приложение
```

---

## ✅ Проверка после установки

1. ✅ Название приложения: "MakTraher"
2. ✅ Иконка: (нужно заменить)
3. ✅ Цвета: Apple Blue/Gray/Green
4. ✅ Пакет: `com.maktraher.mobile`
5. ✅ Версия: 1.0.0

---

## 📞 Поддержка

Если возникнут проблемы:
1. Проверьте версию Android Studio
2. Обновите Android SDK
3. Очистите кэш Gradle: `./gradlew clean`
4. Перезапустите Android Studio

---

**Удачной сборки! 🎉**
