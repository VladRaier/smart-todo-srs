# Диаграммы поведения Smart Collection

Документация лабораторной работы № 5. Модель соответствует предметной области репозитория: учёт личной коллекции книг, винила, фильмов и игр.

## Актор
- **Пользователь** — просматривает и изменяет коллекцию, статусы, категории и список желаемого.

## Use Case
- Исходник: [use_case_diagram.puml](../use_case/use_case_diagram.puml).
- Диаграмма: [use_case_diagram.svg](../use_case/use_case_diagram.svg).

Основные варианты использования: просмотр коллекции и карточки объекта; добавление, редактирование и удаление объекта; изменение статуса; фильтрация по типу и категории; управление списком желаемого.

## Диаграммы последовательности
- Добавление объекта: [PlantUML](sequence/add_item_sequence.puml) · [SVG](sequence/add_item_sequence.svg)
- Изменение статуса: [PlantUML](sequence/update_status_sequence.puml) · [SVG](sequence/update_status_sequence.svg)
- Фильтрация по категории: [PlantUML](sequence/filter_by_category_sequence.puml) · [SVG](sequence/filter_by_category_sequence.svg)
- Добавление в список желаемого: [PlantUML](sequence/wishlist_sequence.puml) · [SVG](sequence/wishlist_sequence.svg)

## Соответствие базе данных
Используются таблицы items, collection_types, statuses, categories, item_categories и wishlist из database/schema.sql. Фильтрация по категории использует связь M:N через item_categories; список желаемого ссылается на items.item_id.

Диаграммы описывают целевое поведение на уровне интерфейса, прикладного сервиса и SQLite. Они не означают, что REST API или все экраны уже реализованы в текущем прототипе.
