# GitLab CI/CD для GeekPortal Flutter

## Обзор

Этот проект использует GitLab CI/CD для автоматической сборки, тестирования и деплоя Flutter приложения на все поддерживаемые платформы.

## Теги раннеров

- `santa` - основной тег для раннеров
- `docker` - тег для Docker-совместимых раннеров

## Этапы CI/CD

### 1. Тестирование (`test`)
- Запуск unit тестов
- Статический анализ кода
- Генерация кода с помощью build_runner

### 2. Сборка (`build`)
Отдельные джобы для каждой платформы и конфигурации:

#### Android
- `build_android_apk` - сборка APK файла
- `build_android_aab` - сборка App Bundle

#### iOS
- `build_ios_debug` - сборка Debug версии
- `build_ios_release` - сборка Release версии

#### Web
- `build_web_debug` - сборка Debug версии
- `build_web_release` - сборка Release версии

#### macOS
- `build_macos_debug` - сборка Debug версии
- `build_macos_release` - сборка Release версии

#### Linux
- `build_linux_debug` - сборка Debug версии
- `build_linux_release` - сборка Release версии

#### Windows
- `build_windows_debug` - сборка Debug версии
- `build_windows_release` - сборка Release версии

### 3. Деплой (`deploy`)
- `deploy_docker` - создание и публикация Docker образа
- `deploy_staging` - деплой на staging (ручной, только для develop)
- `deploy_production` - деплой на production (ручной, только для main и тегов)

## Триггеры

### Автоматические сборки
- При пуше в ветку `main`
- При пуше в ветку `develop`
- При создании тега

### Ручные деплои
- Staging деплой доступен только для ветки `develop`
- Production деплой доступен только для ветки `main` и тегов

## Артефакты

Все собранные файлы сохраняются как артефакты на 30 дней:
- APK/AAB файлы для Android
- Собранные приложения для iOS, macOS, Linux, Windows
- Web файлы для деплоя

## Docker образ

Создается многоэтапный Docker образ с nginx для раздачи web версии приложения.

### Использование образа

```bash
# Запуск контейнера
docker run -p 8080:80 registry.gitlab.com/username/geek_portal_flutter:latest

# Доступ к приложению
open http://localhost:8080
```

## Настройка раннеров

### Требования к раннерам
- Docker support
- Минимум 4GB RAM
- Минимум 10GB свободного места
- Поддержка тегов `santa` и `docker`

### Регистрация раннера

```bash
# Регистрация раннера с тегами
gitlab-runner register \
  --url "https://gitlab.com/" \
  --registration-token "PROJECT_REGISTRATION_TOKEN" \
  --description "Flutter Builder" \
  --executor "docker" \
  --docker-image "ubuntu:22.04" \
  --tag-list "santa,docker" \
  --run-untagged="false" \
  --locked="false"
```

## Переменные окружения

См. файл `.gitlab-ci-variables.md` для полного списка переменных.

### Обязательные переменные
- `CI_REGISTRY_*` - настройки Docker registry (автоматически)

### Рекомендуемые переменные
- `SLACK_WEBHOOK_URL` - для уведомлений
- `TELEGRAM_BOT_TOKEN` и `TELEGRAM_CHAT_ID` - для уведомлений

## Мониторинг

### Уведомления
- Успешные сборки: ✅ в логах
- Неудачные сборки: ❌ в логах
- Возможна интеграция со Slack/Telegram

### Метрики
- Время сборки каждой платформы
- Размер артефактов
- Покрытие тестами

## Troubleshooting

### Частые проблемы

1. **Ошибка сборки Android**
   - Проверьте версию Java (требуется OpenJDK 11)
   - Убедитесь в наличии Android SDK

2. **Ошибка сборки iOS**
   - iOS сборка выполняется без подписи кода
   - Для production требуется настройка сертификатов

3. **Ошибка Docker**
   - Проверьте доступ к registry
   - Убедитесь в наличии Docker-in-Docker

4. **Таймаут сборки**
   - Увеличьте timeout для джобов
   - Оптимизируйте кэширование

### Логи
Все логи доступны в GitLab CI/CD интерфейсе:
- **Pipelines** > выберите pipeline > **Jobs** > выберите job

## Оптимизация

### Кэширование
- Flutter SDK кэшируется между сборками
- Зависимости кэшируются в `.pub-cache/`
- Build артефакты кэшируются в `build/`

### Параллелизация
- Каждая платформа собирается параллельно
- Debug и Release версии собираются независимо

### Ресурсы
- Используйте мощные раннеры для быстрой сборки
- Настройте auto-scaling для пиковых нагрузок
