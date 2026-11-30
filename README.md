# IoT Platform — Quick Start

## 1. Требования

- Git
- Docker
- Docker Compose v2
- Docker Buildx
- OpenSSL

Устанавливать Java, Maven и PostgreSQL отдельно не нужно.

## 2. Подготовка проекта

После клонирования репозитория перейдите в его корневую директорию и загрузите сабмодули:

```bash
git submodule update --init --recursive
```

Создайте файл с настройками окружения:

```bash
cp .env.example .env
```

## 3. Настройка ключей

Сгенерируйте токен для взаимодействия сервисов:

```bash
openssl rand -hex 32
```

Вставьте полученное значение в `NOTIFICATION_DATA_TOKEN` в файле `.env`.

Сгенерируйте ключ для восстановления паролей:

```bash
openssl rand -base64 32
```

Вставьте полученное значение после `v1:`:

```dotenv
PASSWORD_RESET_ACTIVE_KEY=v1
PASSWORD_RESET_KEYS=v1:ВАШ_КЛЮЧ
```

## 4. Настройка SMTP

Для отправки писем используется Gmail SMTP.

1. Включите двухэтапную аутентификацию в аккаунте Google.
2. Перейдите на https://myaccount.google.com/apppasswords.
3. Создайте пароль приложения с названием `IoT Platform`.
4. Скопируйте полученный пароль без пробелов.

Заполните соответствующие поля в `.env`:

```dotenv
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password
SMTP_FROM=your-email@gmail.com
SMTP_FROM_NAME=IoT Platform
SMTP_SECURITY=STARTTLS
```

Используйте пароль приложения, а не пароль от аккаунта Google.

**Не добавляйте файл `.env` в Git.**

## 5. Запуск

Из корневой директории проекта выполните:

```bash
docker compose up -d --build
```

При первом запуске сборка может занять несколько минут.

После запуска откройте frontend: **http://localhost:3001**

## 6. Адреса и порты

### Внешние

| Сервис | Адрес |
|---|---|
| Frontend | http://localhost:3001 |
| Core API | http://localhost:8082 |
| HTTP Adapter | http://localhost:8080 |
| RabbitMQ Management | http://localhost:15672 |

Данные для входа в RabbitMQ Management:

- Логин: `iot`
- Пароль: `iot`

### Внутренние

| Сервис | Адрес |
|---|---|
| PostgreSQL | `postgres:5432` |
| RabbitMQ | `rabbitmq:5672` |
| Core | `core:8082` |
| Notification Service | `notification:8081` |
| HTTP Adapter | `adapter:8080` |
| Frontend | `front:80` |

Внутренние адреса доступны только внутри Docker-сети.

## 7. Полезные команды

Состояние контейнеров:

```bash
docker compose ps
```

Просмотр логов:

```bash
docker compose logs -f
```

Логи Core и Notification Service:

```bash
docker compose logs -f core notification
```

Остановка платформы:

```bash
docker compose stop
```

Повторный запуск:

```bash
docker compose start
```

Пересборка после изменения исходников:

```bash
docker compose up -d --build
```

Сборка образа отдельного сервиса:

```bash
docker compose build front
```

Перезапуск отдельного сервиса без пересборки:

```bash
docker compose restart front
```

Пересборка образа и пересоздание отдельного контейнера:

```bash
docker compose up -d --build --no-deps front
```

Вместо `front` можно указать название другого сервиса: `core`, `notification` или `adapter`.

Обновление сабмодулей до версий, зафиксированных в репозитории:

```bash
git pull
git submodule update --init --recursive
```

Удаление контейнеров с сохранением данных:

```bash
docker compose down
```

Полный сброс:

```bash
docker compose down -v
```

**Внимание:** полный сброс удаляет все данные PostgreSQL и RabbitMQ.

## 8. Настройка Telegram (необязательно)

Для подключения Telegram-уведомлений укажите токен бота в файле .env:

```
TELEGRAM_BOT_TOKEN=your-bot-token
```
---

Конфигурация предназначена для локальной разработки. Telegram-уведомления по умолчанию не подключены.