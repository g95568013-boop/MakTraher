# 🎉 MakTraher - Android VPN Client

**Адаптированная версия v2rayNG с Apple дизайном**

## 📋 О проекте

MakTraher - это мощный VPN клиент для Android, основанный на популярном проекте v2rayNG (51k+ звёзд на GitHub).

### ✨ Особенности
- ✅ Поддержка Xray-core и V2Ray-core
- ✅ Apple дизайн (цветовая схема)
- ✅ Современный UI с Material Design 3
- ✅ Множество протоколов (VMess, VLESS, Trojan, Shadowsocks и др.)
- ✅ Подписка на серверы
- ✅ Сканер QR-кодов
- ✅ Пинг тесты
- ✅ И многое другое...

### 🎨 Дизайн
- **Primary Color**: Apple Blue `#007AFF`
- **Secondary Color**: Apple Gray `#5E5E5E`
- **Tertiary Color**: Apple Green `#34C759`
- **Surface**: Apple Light Gray `#F2F2F7`

---

## 🚀 Быстрый старт

### Требования
- ✅ Android Studio (Hedgehog | 2023.1.1 или новее)
- ✅ JDK 17+ (входит в Android Studio)
- ✅ Android SDK API 24-36

### Сборка APK (2 варианта)

#### Вариант 1: Через Android Studio (рекомендуется)
```bash
1. Откройте Android Studio
2. File → Open → выберите папку V2rayNG
3. Дождитесь синхронизации Gradle
4. Build → Build Bundle(s)/APK(s) → Build APK(s)
5. APK будет в: app/build/outputs/apk/debug/app-debug.apk
```

#### Вариант 2: Через PowerShell
```powershell
# В папке v2rayNG-master/V2rayNG
.\build-apk.ps1
```

### Подробная инструкция
👉 Смотрите `СБОРКА_MAKTRAHER.md` для полной инструкции

---

## 📦 Что изменено

### ✅ Выполненные изменения
- ✅ **Имя пакета**: `com.v2ray.ang` → `com.maktraher.mobile`
- ✅ **Название**: v2rayNG → MakTraher
- ✅ **Версия**: 2.0.9 → 1.0.0
- ✅ **Цвета**: Apple дизайн (Blue/Gray/Green)
- ✅ **Документация**: обновлена

### ⚠️ Требует внимания
- ⚠️ **Иконки**: нужно заменить на свои (см. `ИЗМЕНЕНИЯ.md`)

👉 Полный список изменений: `ИЗМЕНЕНИЯ.md`

---

## 📱 Установка APK

### Через ADB
```powershell
adb install app-debug.apk
```

### Через устройство
1. Скопируйте APK на устройство
2. Откройте через файловый менеджер
3. Разрешите установку из неизвестных источников
4. Установите

---

## 📂 Структура проекта

```
v2rayNG-master/
├── V2rayNG/                    # Основной Android проект
│   ├── app/                    # Модуль приложения
│   │   ├── src/
│   │   │   ├── main/
│   │   │   │   ├── java/com/maktraher/mobile/  # Kotlin код
│   │   │   │   └── res/                         # Ресурсы
│   │   │   └── test/                            # Тесты
│   │   └── build.gradle.kts                     # Конфигурация
│   └── build.gradle.kts
├── AndroidLibXrayLite/         # Xray-core библиотека
├── build-apk.ps1               # Скрипт сборки
├── СБОРКА_MAKTRAHER.md         # Инструкция по сборке
├── ИЗМЕНЕНИЯ.md                # Список изменений
└── README_MAKTRAHER.md         # Этот файл
```

---

## 🔧 Настройка проекта

### Замена иконок
```
Путь: app/src/main/res/mipmap-*/

Размеры:
- mipmap-mdpi: 48x48
- mipmap-hdpi: 72x72
- mipmap-xhdpi: 96x96
- mipmap-xxhdpi: 144x144
- mipmap-xxxhdpi: 192x192
```

### Изменение текстов
```
Путь: app/src/main/res/values/strings.xml

Измените app_name и другие строки
```

### Удаление функций
```
Для упрощения можно удалить:
- Scanner (QR код)
- Подписка
- Другие ненужные функции

См. ИЗМЕНЕНИЯ.md для деталей
```

---

## 🐛 Troubleshooting

### Ошибка: SDK not found
```
Решение:
File → Settings → Android SDK → Установите Android 14 (API 34)
```

### Ошибка: JDK not found
```
Решение:
File → Settings → Build Tools → Gradle → Gradle JDK: bundled JDK
```

### Ошибка: Build failed
```
Решение:
1. File → Invalidate Caches / Restart
2. ./gradlew clean
3. Повторите сборку
```

---

## 📄 Лицензия

Этот проект основан на v2rayNG и распространяется под лицензией GPL-3.0.

Оригинальный проект: https://github.com/2dust/v2rayNG

---

## 📞 Поддержка

Для получения помощи:
1. 👉 Смотрите `СБОРКА_MAKTRAHER.md` - полная инструкция
2. 👉 Смотрите `ИЗМЕНЕНИЯ.md` - список изменений
3. 👉 Оригинальная документация: https://github.com/2dust/v2rayNG

---

## 🎯 Следующие шаги

1. ✅ Соберите APK (см. `СБОРКА_MAKTRAHER.md`)
2. ✅ Замените иконки (см. `ИЗМЕНЕНИЯ.md`)
3. ✅ Протестируйте на устройстве
4. ✅ Опубликуйте в Google Play (при необходимости)

---

**Удачи с MakTraher! 🚀**
