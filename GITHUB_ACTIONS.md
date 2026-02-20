# 🚀 GitHub Actions - Автоматическая сборка APK

## 📋 Что это такое?

GitHub Actions автоматически собирает APK MakTraher на серверах GitHub каждый раз, когда вы:
- ✅ Пушите код в репозиторий
- ✅ Создаёте Pull Request
- ✅ Запускаете вручную (workflow_dispatch)

---

## 🎯 Как использовать

### Вариант 1: Автоматическая сборка при push

```bash
# 1. Зафиксируйте изменения
git add .
git commit -m "Update MakTraher"

# 2. Запушьте в GitHub
git push origin main

# 3. GitHub Actions автоматически начнёт сборку
# 4. APK будет доступен в Actions → Build MakTraher APK → Artifacts
```

### Вариант 2: Ручной запуск сборки

1. Откройте GitHub репозиторий
2. Перейдите в **Actions** вкладку
3. Выберите **Build MakTraher APK**
4. Нажмите **Run workflow**
5. Выберите ветку и тип сборки (debug/release)
6. Нажмите **Run workflow**

---

## 📦 Как скачать APK

### Через GitHub Web Interface:
1. Откройте **Actions** вкладку
2. Выберите нужный workflow run
3. Прокрутите вниз до **Artifacts**
4. Нажмите на нужный artifact
5. APK скачается как ZIP архив
6. Распакуйте архив

### Через GitHub CLI:
```bash
# Список запусков
gh run list --workflow=build.yml

# Скачать артефакты
gh run download <run-id>
```

---

## 🏗️ Типы сборок

### Debug APK (по умолчанию)
- ✅ Не требует подписи
- ✅ Быстрая сборка
- ✅ Для тестирования
- ✅ Все архитектуры в одном APK

**Артефакты:**
- `MakTraher-Debug-APK` - универсальный APK

### Release APK
- ⚠️ Требует keystore secrets
- ✅ Оптимизирован для продакшена
- ✅ Раздельные APK для каждой архитектуры
- ✅ Для публикации в Google Play

**Артефакты:**
- `MakTraher-Release-APK-arm64-v8a` - 64-bit ARM (новые устройства)
- `MakTraher-Release-APK-armeabi-v7a` - 32-bit ARM (старые устройства)
- `MakTraher-Release-APK-x86` - Intel x86 (эмуляторы)

---

## 🔐 Настройка Release сборки (опционально)

Для подписания Release APK нужно добавить secrets в GitHub:

### Шаг 1: Создать Keystore
```bash
# На вашем компьютере
keytool -genkey -v -keystore maktraher.jks -keyalg RSA -keysize 2048 -validity 10000 -alias maktraher
```

### Шаг 2: Добавить secrets в GitHub
1. Откройте репозиторий на GitHub
2. Settings → Secrets and variables → Actions
3. Добавьте следующие secrets:

| Secret Name | Описание |
|-------------|----------|
| `APP_KEYSTORE_BASE64` | Keystore файл в base64 |
| `APP_KEYSTORE_PASSWORD` | Пароль keystore |
| `APP_KEYSTORE_ALIAS` | Alias ключа (maktraher) |
| `APP_KEY_PASSWORD` | Пароль ключа |

### Шаг 3: Конвертировать keystore в base64
```bash
# Linux/Mac
base64 -i maktraher.jks | pbcopy

# Windows PowerShell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("maktraher.jks"))
```

---

## 📊 Статус сборки

### Где посмотреть статус:
1. **GitHub Actions** вкладка - список всех сборок
2. **README.md** - бейдж статуса (если добавлен)
3. **Summary** - подробная информация о сборке

### Цвета статусов:
- ✅ **Green** - сборка успешна, APK готов
- ❌ **Red** - ошибка сборки, нужно исправить
- 🟡 **Yellow** - сборка в процессе
- ⚪ **Grey** - сборка ожидает

---

## 🐛 Troubleshooting

### Сборка не запускается
```
Решение:
1. Убедитесь, что workflow файл в .github/workflows/
2. Проверьте права на файл (chmod +x)
3. Убедитесь, что ветка соответствует on: push branches
```

### Ошибка: SDK not found
```
Решение:
- GitHub Actions автоматически устанавливает SDK
- Проверьте версию Android SDK в workflow
```

### Ошибка: Build failed
```
Решение:
1. Посмотрите логи ошибки в Actions
2. Проверьте синтаксис в build.gradle.kts
3. Убедитесь, что все submodule'ы загружены
```

### APK не скачивается
```
Решение:
1. Убедитесь, что сборка успешна (зелёный статус)
2. Проверьте, что артефакты загружены
3. Попробуйте через GitHub CLI: gh run download
```

---

## 📋 Структура workflow

```yaml
name: Build MakTraher APK
on:
  push:                 # При push в main/master/develop
  pull_request:         # При создании PR
  workflow_dispatch:    # Ручной запуск

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - Checkout code
      - Setup Android SDK
      - Install NDK
      - Build libhevtun
      - Download libv2ray
      - Setup Java
      - Build APK (Debug/Release)
      - Upload Artifacts
```

---

## 🎯 Следующие шаги

### После успешной сборки:
1. ✅ Скачайте APK из Artifacts
2. ✅ Установите на устройство для тестирования
3. ✅ Проверьте функциональность
4. ✅ Если всё работает - публикуйте в Google Play

### Для публикации в Google Play:
1. ✅ Настройте keystore secrets (см. выше)
2. ✅ Соберите Release APK
3. ✅ Загрузите в Google Play Console
4. ✅ Заполните информацию о приложении
5. ✅ Опубликуйте

---

## 📞 Полезные ссылки

- GitHub Actions Docs: https://docs.github.com/en/actions
- Android Build: https://developer.android.com/build
- GitHub Secrets: https://docs.github.com/en/actions/security-guides/encrypted-secrets

---

**Удачной сборки! 🚀**

Если возникнут вопросы - смотрите логи в GitHub Actions.
