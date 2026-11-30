<div align="center">

# 🔥 Ignis (Ignispro) — Streamlit викторина аренасы

**Интерактивная аркадная викторина по Python & Streamlit на казахском языке (кириллица) с мультиплеером в реальном времени на Socket.io, Соло-режимом, Классической ареной и режимом на выживание «Блиц-арена 🔥».**

![Next.js](https://img.shields.io/badge/Next.js_15-0D0F14?style=for-the-badge&logo=nextdotjs&logoColor=white)
![React](https://img.shields.io/badge/React_19-0D0F14?style=for-the-badge&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-0284C7?style=for-the-badge&logo=typescript&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_v4-0D0F14?style=for-the-badge&logo=tailwindcss&logoColor=38BDF8)
![Socket.io](https://img.shields.io/badge/Socket.io_4-FF5E1A?style=for-the-badge&logo=socketdotio&logoColor=white)
![Prisma](https://img.shields.io/badge/Prisma_+_SQLite_WAL-00E676?style=for-the-badge&logo=prisma&logoColor=061A0E)
![Docker](https://img.shields.io/badge/Docker_Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)

<p>
  <a href="#-скриншоты-интерфейса">Скриншоты</a> •
  <a href="#-возможности">Возможности</a> •
  <a href="#-стек-технологий">Стек</a> •
  <a href="#-нагрузочный-тест">Нагрузочный тест</a> •
  <a href="#-быстрый-запуск">Запуск</a> •
  <a href="#-структура-репозитория">Структура</a>
</p>

</div>

---

## 🎮 Скриншоты интерфейса

### Главное лобби (Tactile Arcade UI)
Компактная двухколоночная сетка: быстрый старт, выбор режима, 5 кликабельных тем Streamlit, 6-ячеечный ввод PIN-кода, список открытых комнат с бейджами (`Классика` / `Блиц 🔥`) и живая панель «Достар».

![Главное лобби Ignis](docs/screenshots/lobby.png)

### Настройка и создание комнаты («Бөлме құру»)
Переключение между **«Классикалық арена»** и **«Блиц-арена 🔥»**, выбор темы, открытая/закрытая комната, тактильный переключатель таймера (`20 сек` – `1 мин`) и лимит игроков до `100`.

![Создание комнаты Ignis](docs/screenshots/create-room.png)

### Блиц-арена 🔥 (до 50+ игроков в реальном времени)
Шахматный секундомер с десятыми (`60.0с`, `+5.0с 🔥` за верный ответ, `-10.0с 💥` за ошибку), компактная полоса выживших (**Топ-10 + «Сіз»**), звуковое напряжение при `< 10.0с` и режим наблюдателя при выбывании (**«Жанып кетті 💀»**).

![Блиц-арена на 50 игроков](docs/screenshots/blitz-arena.png)

### Промежуточные итоги раунда и «Үздік 5 ойыншы»
Тактильный бейдж статуса (`Дұрыс! 🔥`, `Қате! ❌`, `Уақыт бітті! ⏳`), капсула правильного ответа, заметка «Түсіндірме», живой 5-секундный прогресс-бар и плавная перестановка строк через Framer Motion `layoutId`.

![Промежуточные итоги раунда](docs/screenshots/round-result.png)

### Финальный подиум 1–3 мест
Неоновый подиум Ignis с салютом конфетти, итоговыми очками, прокручиваемой таблицей всех 50 участников и сохранением результатов в «Көшбасшылар тақтасы».

![Финальный подиум Ignis](docs/screenshots/podium.png)

---

## ✨ Возможности

- **3 полноценных режима игры:**
  - **Жеке ойнау (Соло):** «Барлық сұрақтар (50)», «Блиц (15 сұрақ)» или любая из 5 тем, выбор таймера (`20 сек` – `1 мин`), подсветка Python-кода (`prismjs`), хоткеи `1`–`4`, разбор ошибок и таблица лидеров.
  - **Классикалық арена:** синхронный серверный таймер (`serverNow` / `endsAt`), анти-даблклик, досрочный переход при ответе всех игроков, анимация Топ-5 и подиум.
  - **Блиц-арена 🔥 (`blitz_survival`):** личный банк времени `60.0с` (потолок `90.0с`), `+5.0с` за верный ответ, `-10.0с` за ошибку, живая полоса выживших и победа последнего оставшегося.
- **5 тем по Streamlit (на казахском языке):**
  1. `text_display` — *Мәтін мен тақырыптар*
  2. `input_widgets` — *Дерек енгізу виджеттері*
  3. `data_charts` — *Деректер, кестелер мен графиктер*
  4. `layout` — *Интерфейсті орналастыру*
  5. `rerun_model` — *Скрипттің қайта орындалу моделі*
- **Друзья и инвайты:** поиск игроков по `name#tag`, входящие/исходящие заявки, живые статусы (`Желіде` / `Ойында` / `Оффлайн`), всплывающие приглашения с кнопкой «Қосылу».
- **Бесшовный Reconnect (`session_restored`):** перезагрузка (`F5`) посреди раунда возвращает игрока прямо в текущий вопрос с точным остатком времени и очками.
- **Web Audio API:** синтезированные звуки клика, верного ответа, ошибки, ускоряющегося тиканья (`< 10с`) и финиша с кнопкой вкл/выкл в шапке.
- **Производительность и защита:** SQLite в режиме `WAL` + `busy_timeout = 5000`, пакетная запись очков (`createMany`), `express-rate-limit` (100 req/min), per-socket flood guard (10 events/sec), серверная проверка ответов без утечки `correctIndex`.

---

## 🧱 Стек технологий

| Слой | Технологии |
| :--- | :--- |
| **Frontend** | Next.js 15 (App Router), React 19, TypeScript, Tailwind CSS v4, Framer Motion, Lucide, PrismJS, Canvas Confetti |
| **Backend** | Node.js >= 22.12, Express 5, Socket.io 4, Zod, `express-rate-limit` |
| **База данных** | Prisma 7 + SQLite (`better-sqlite3`, режим WAL) |
| **Тестирование** | Node `tsx --test`, Vitest, нагрузочный скрипт `load-test.ts` |
| **Деплой** | Docker Compose (`igniska-back`, `igniska-front`, `nginx:alpine`), systemd + Nginx (`deploy/deploy.sh`) |

---

## 📊 Нагрузочный тест

Проверено на **50 одновременных игроках** (50 ботов в одной комнате, 5 раундов, двойные клики и реконнекты посреди игры):

| Метрика | Результат |
| :--- | :--- |
| Успешно вошли и дошли до финала | **50 / 50** (`0` ошибок) |
| `POST /api/auth/guest` (50 одновременно) | p50 = **81.4 ms** · p95 = **105.4 ms** |
| Socket `join_room` (49 одновременно) | p50 = **35.7 ms** · p95 = **88.6 ms** |
| Socket `submit_answer` (275 событий) | p50 = **0.5 ms** · p95 = **0.8 ms** |
| Юнит + интеграционные тесты (`npm test`) | **43 / 43** passed |

---

## 🚀 Быстрый запуск

### Вариант 1: Docker Compose

```bash
git clone https://github.com/kizsnako/Ignispro.git
cd Ignispro
docker compose up -d --build
```

По умолчанию стек поднимается за Nginx-прокси на `127.0.0.1:3180`. При необходимости обновите `CORS_ORIGINS` и `NEXT_PUBLIC_API_URL` / `NEXT_PUBLIC_SOCKET_URL` в [`docker-compose.yml`](docker-compose.yml).

### Вариант 2: Локальный запуск (Linux / macOS / Windows)

Требуется **Node.js >= 22.12**.

#### 1. Бэкенд (`kah-back`)
```bash
cd kah-back
cp .env.example .env
# В .env укажите CORS_ORIGINS (например: http://localhost:3001)

npm install
npm run db:generate
npm run db:push
npm run db:seed

# Разработка:
npm run dev

# Продакшн:
npm run build
npm start
```

#### 2. Фронтенд (`kah-front`)
```bash
cd kah-front
cp .env.example .env.local
# В .env.local укажите NEXT_PUBLIC_API_URL=http://localhost:3000

npm install

# Разработка (порт 3001):
npm run dev

# Продакшн:
npm run build
npm start
```

### Вариант 3: Автодеплой на VPS (systemd + Nginx)

```bash
sudo DOMAIN=quiz.example.com bash deploy/deploy.sh
```

> **Для ручной настройки Nginx:** в `location /socket.io/` обязательно добавьте `proxy_http_version 1.1;`, `proxy_set_header Upgrade $http_upgrade;` и `proxy_set_header Connection "upgrade";`.

---

## 🧪 Тестирование

```bash
cd kah-back
npm test                # Юнит- и интеграционные тесты (tsx + vitest)
npm run test:multiplayer # Мультиплеерные тесты (vitest)
npm run test:load       # Нагрузочный тест на 50 ботов
npm run validate:questions # Валидация банка вопросов
```

---

## 📁 Структура репозитория

```text
Ignispro/
├── kah-back/                 # Express 5 + Socket.io 4 + Prisma + SQLite (WAL)
│   ├── prisma/               # Схема БД и банк из 50 вопросов на казахском
│   ├── scripts/              # Нагрузочный тест (load-test.ts) и рой ботов (bot-swarm.ts)
│   ├── src/                  # REST-роуты, RoomManager, BlitzMatch, Socket.io
│   ├── tests/                # 43 юнит- и интеграционных теста
│   ├── Dockerfile            # Контейнер бэкенда
│   └── API_CONTRACT.md       # Полный контракт REST + Socket.io
├── kah-front/                # Next.js 15 (App Router) + Tailwind v4 + Framer Motion
│   ├── src/
│   │   ├── app/              # /, /solo, /room/[pin], /leaderboard
│   │   ├── components/       # Lobby, SoloGame, MultiplayerRoom, BlitzArena, FriendsPanel
│   │   ├── context/          # AppContext (синглтон Socket.io + сессия)
│   │   └── lib/              # config.ts, api.ts, socket.ts, sound.ts, topics.ts
│   └── Dockerfile            # Контейнер фронтенда
├── deploy/                   # Скрипт деплоя (deploy.sh) и конфиги Nginx
├── docs/screenshots/         # Скриншоты интерфейса
└── docker-compose.yml        # Оркестрация backend + frontend + nginx
```
