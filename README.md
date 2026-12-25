<div align="center">
  <img src="docs/screenshot.jpg" alt="Скриншот Discounts For Steam" width="100%" />

  # Discounts For Steam

  **Находите игры Steam со скидками и покупайте любимые игры дешевле.**

  [Возможности](#возможности) · [Технологии](#технологии) · [Установка](#установка-и-запуск) · [API](#api)
</div>

> Поместите скриншот проекта в `docs/screenshot.png`. Если у вас другой путь к изображению, измените его в теге `<img>` выше.

## О проекте

Discounts For Steam — веб-приложение для просмотра скидок на игры в Steam. Можно искать игры по названию, сортировать их по цене, размеру скидки или рейтингу Steam, а также переходить на страницу игры в магазине.

Проект состоит из frontend на React и backend на FastAPI. Backend получает информацию об акциях из [CheapShark API](https://www.cheapshark.com/), сохраняет её в PostgreSQL и обновляет данные каждый час.

## Возможности

- Просмотр игр Steam со скидками.
- Поиск игр по названию.
- Сортировка по цене со скидкой, размеру скидки и рейтингу Steam.
- Отображение обычной цены, цены со скидкой и процента скидки.
- Отображение процента положительных отзывов Steam.
- Постраничная навигация.
- Автоматическое обновление данных в базе каждый час.

## Технологии

**Frontend**
- React 19
- TypeScript
- Vite 8
- CSS Modules

**Backend**
- Python
- FastAPI
- Uvicorn
- asyncpg
- httpx
- PostgreSQL

**Внешние сервисы**
- CheapShark API — получение данных об акциях.
- GitHub Pages — размещение frontend.

## Установка и запуск

### Что понадобится

Перед началом установите:

- [Git](https://git-scm.com/)
- [Node.js](https://nodejs.org/) версии 20.19+ или 22.12+
- npm (устанавливается вместе с Node.js)
- [Python](https://www.python.org/) версии 3.10+
- PostgreSQL

### 1. Клонирование проекта

```bash
git clone https://github.com/rootfishbtw/DiscountsForSteam.git
cd DiscountsForSteam
```

Если адрес репозитория отличается, используйте свой URL.

### 2. Создание базы данных

Создайте базу данных PostgreSQL. Например, через `psql`:

```sql
CREATE DATABASE discounts_for_steam;
```

Затем из корневой папки проекта выполните SQL-файл `scheme.sql`. Он создаёт расширение `pg_trgm`, таблицу `games` и индекс для поиска по названию:

```bash
psql -U postgres -d discounts_for_steam -f scheme.sql
```

Если PostgreSQL запущен на другом компьютере или порту, добавьте параметры `-h` и `-p`. Например:

```bash
psql -h localhost -p 5432 -U postgres -d discounts_for_steam -f scheme.sql
```

### 3. Настройка и запуск backend

Откройте терминал в корневой папке проекта и перейдите в `backend`:

```bash
cd backend
```

Создайте виртуальное окружение.

**Windows (PowerShell)**

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Если PowerShell запрещает запуск скрипта активации, разрешите его для текущего окна терминала:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

**Linux / macOS**

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Установите зависимости:

```bash
python -m pip install -r requirements.txt
```

Создайте файл `.env` в папке `backend` и укажите строку подключения к PostgreSQL:

```env
DATA_BASE_URL=postgresql://USER:PASSWORD@HOST:5432/DATABASE_NAME
```

Например, если база данных находится на этом же компьютере:

```env
DATA_BASE_URL=postgresql://postgres:your_password@localhost:5432/discounts_for_steam
```

Замените имя пользователя, пароль, адрес и название базы на свои. Не публикуйте `.env` и не добавляйте его в Git.

Запустите backend:

```bash
uvicorn main:app --reload
```

После запуска API будет доступно по адресам:

- API: `http://127.0.0.1:8000`
- Документация API: `http://127.0.0.1:8000/docs`
- Проверка состояния: `http://127.0.0.1:8000/ping`

При запуске backend подключается к PostgreSQL и запускает фоновое обновление данных: первый запрос выполняется сразу, последующие — каждый час.

### 4. Настройка и запуск frontend

Откройте **второй терминал** в корневой папке проекта и перейдите в `frontend`:

```bash
cd frontend
npm install
npm run dev
```

Vite выведет адрес локального сервера. Обычно это `http://localhost:5173`. Откройте его в браузере.

## Команды frontend

Выполняйте команды из папки `frontend`:

| Команда | Назначение |
| --- | --- |
| `npm run dev` | Запуск сервера разработки. |
| `npm run build` | Проверка TypeScript и сборка проекта. |
| `npm run preview` | Локальный просмотр production-сборки. |
| `npm run lint` | Проверка кода с помощью Oxlint. |

## API

### `GET /ping`

Проверка доступности backend.

Пример ответа:

```json
{
  "status": "ok"
}
```

### `GET /games`

Получение списка игр с постраничной навигацией.

| Параметр | По умолчанию | Описание |
| --- | --- | --- |
| `search` | Пустая строка | Поиск по названию игры. |
| `sort` | `1` | Режим сортировки (`1`–`6`). |
| `page` | `1` | Номер страницы (минимум `1`). |
| `limit` | `60` | Количество результатов (максимум `60`). |

Режимы сортировки:

| Значение | Сортировка |
| --- | --- |
| `1` | Цена со скидкой — по убыванию |
| `2` | Цена со скидкой — по возрастанию |
| `3` | Размер скидки — по убыванию |
| `4` | Размер скидки — по возрастанию |
| `5` | Рейтинг Steam — по убыванию |
| `6` | Рейтинг Steam — по возрастанию |

Пример запроса:

```text
GET http://127.0.0.1:8000/games?page=1&limit=60&search=portal&sort=3
```