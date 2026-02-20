# 🚀 Как получить APK через GitHub Actions

## 📋 Быстрый старт (3 шага)

### Шаг 1: Создать репозиторий на GitHub
1. Перейдите на https://github.com/new
2. Назовите репозиторий: `MakTraher`
3. Не добавляйте README, .gitignore или license (у нас уже есть)
4. Нажмите **Create repository**

### Шаг 2: Загрузить код на GitHub
```powershell
cd v2rayNG-master

# Настройте Git (если первый раз)
git config user.name "Ваше Имя"
git config user.email "ваш@email.com"

# Запустите скрипт настройки
.\setup-github.ps1 -GitHubRepo "https://github.com/ВАШ_USERNAME/MakTraher.git"
```

### Шаг 3: Запустить сборку APK
1. Откройте ваш репозиторий на GitHub
2. Нажмите на вкладку **Actions**
3. Выберите **Build MakTraher APK**
4. Нажмите кнопку **Run workflow**
5. Нажмите **Run workflow** (зелёная кнопка)
6. Подождите 5-10 минут сборки

### Шаг 4: Скачать APK
1. После успешной сборки откройте её
2. Прокрутите вниз до раздела **Artifacts**
3. Нажмите на **MakTraher-Debug-APK**
4. APK скачается как ZIP архив
5. Распакуйте архив - внутри будет `app-debug.apk`

---

## 🎯 Как это работает

```
Ваш ПК                    GitHub                    GitHub Actions
   │                         │                            │
   ├── git push ───────────>│                            │
   │                         ├── Trigger workflow ──────>│
   │                         │                            ├── Setup Android SDK
   │                         │                            ├── Download dependencies
   │                         │                            ├── Build APK
   │                         │<────────── Upload APK ─────│
   │                         │                            │
   ├── Download APK ───────>│                            │
   │                         │                            │
```

---

## 📦 Типы сборок

### Debug APK (по умолчанию)
- ✅ Быстрая сборка (5-10 минут)
- ✅ Не требует подписи
- ✅ Универсальный APK (все архитектуры)
- ✅ Для тестирования

### Release APK (опционально)
- ⚠️ Требует настройки keystore secrets
- ✅ Оптимизирован для продакшена
- ✅ Раздельные APK для разных архитектур
- ✅ Для публикации в Google Play

---

## 🔧 Два способа запуска сборки

### Способ 1: Автоматически (при push)
```bash
# Любой push в main/master/develop запускает сборку
git add .
git commit -m "Update app"
git push origin main
```

### Способ 2: Вручную (через GitHub UI)
1. Actions → Build MakTraher APK
2. Run workflow → Выберите тип сборки → Run

---

## 📊 Где посмотреть статус сборки

### GitHub Web UI:
- **Actions** вкладка - список всех сборок
- Зелёный ✅ = успешно, APK готов
- Красный ❌ = ошибка, нужно исправить
- Жёлтый 🟡 = сборка в процессе

### Уведомления:
- GitHub отправит email о результате сборки
- В самом GitHub будет уведомление

---

## 🐛 Если сборка не удалась

### Посмотрите логи ошибки:
1. Откройте неудачную сборку
2. Нажмите на шаг с ошибкой
3. Прокрутите вниз до красного текста
4. Исправьте ошибку в коде
5. Запустите сборку снова

### Частые ошибки:
- **SDK not found** - GitHub Actions автоматически устанавливает, попробуйте снова
- **Build failed** - проверьте синтаксис в build.gradle.kts
- **Permission denied** - проверьте права на файлы

---

## 📱 Установка APK

### Через ADB:
```powershell
adb install app-debug.apk
```

### Через устройство:
1. Скопируйте APK на телефон
2. Откройте через файловый менеджер
3. Разрешите установку из неизвестных источников
4. Установите

---

## 🎨 Что в APK

✅ Название: MakTraher
✅ Пакет: com.maktraher.mobile
✅ Версия: 1.0.0
✅ Иконка: MT (Apple Blue)
✅ Цвета: Apple Design
✅ Функции: Все функции v2rayNG

---

## 📞 Подробная документация

- 📄 `GITHUB_ACTIONS.md` - полная документация GitHub Actions
- 📄 `СБОРКА_MAKTRAHER.md` - сборка через Android Studio
- 📄 `ИЗМЕНЕНИЯ.md` - список всех изменений
- 📄 `README_MAKTRAHER.md` - краткий гайд

---

**Удачи с MakTraher! 🚀**

Если возникнут вопросы - смотрите логи в GitHub Actions.
