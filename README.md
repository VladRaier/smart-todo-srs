# smart-todo-srs

Техническое задание и материалы проекта. В текущих GitHub Issues функциональность описана как приложение для учёта личной коллекции (книги, винил, фильмы и игры).

## Структура базы данных

Лабораторная работа 4 — проектирование реляционной базы данных и нормализация до 3NF.

- `database/schema.sql` — SQLite DDL: таблицы, ограничения, внешние ключи, триггер и индексы.
- `database/seed_data.sql` — демонстрационные записи.
- `database/normalization.md` — описание перехода от денормализованной структуры к 3NF.
- `docs/database/er_diagram.svg` — ER-диаграмма.
- `docs/database/er_diagram.mmd` — редактируемый исходник Mermaid ER.

## Запуск SQL

В SQLite выполните сначала `database/schema.sql`, затем `database/seed_data.sql`.

Для проверки внешних ключей включайте `PRAGMA foreign_keys = ON;` в каждом подключении к SQLite.

## Основные сущности

`items`, `collection_types`, `statuses`, `categories`, `item_categories`, `wishlist`.

Связь объектов с категориями — многие-ко-многим через `item_categories`. Подробное обоснование нормализации приведено в `database/normalization.md`.

## Диаграмма и Wiki-документация

- PNG-диаграмма: [docs/database/er_diagram.png](docs/database/er_diagram.png)
- Страница проектной документации (готовый материал для GitHub Wiki): [docs/wiki/Database-Design.md](docs/wiki/Database-Design.md)
