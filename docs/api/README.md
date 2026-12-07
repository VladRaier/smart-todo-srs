# Smart Collection API — документация лабораторной работы №6

## Важное замечание о реализации
В текущем репозитории нет серверного приложения и действующего REST API: проект содержит статическую HTML/CSS/JavaScript-страницу и модель базы данных SQLite. Поэтому коллекция предназначена для **Postman Mock Server** и демонстрирует контракт API, спроектированный по сущностям `items`, `collection_types`, `statuses`, `categories`, `item_categories` и `wishlist`. Mock Server возвращает заранее заданные примеры, а не выполняет реальные операции с SQLite.

## Импорт
1. Откройте Postman → **Import**.
2. Импортируйте `Smart-Collection-API.postman_collection.json`.
3. Импортируйте `Smart-Collection-Local.postman_environment.json`.
4. В коллекции и окружении замените `base_url` на URL созданного Mock Server.

## Создание Mock Server
1. В Postman откройте **New → Mock Server**.
2. Выберите **Create a new mock server** и импортированную коллекцию **Smart Collection API**.
3. Включите сохранение URL в новое окружение либо скопируйте выданный URL.
4. В окружении **Smart Collection Local** задайте `base_url` равным выданному адресу (без завершающего слеша).
5. Выберите окружение и отправьте запросы. Для ответов Mock Server использует сохранённые в запросах Examples.

> URL Mock Server создаётся в аккаунте Postman и не может быть заранее сгенерирован в GitHub. Значение `YOUR-MOCK-ID` — явная заглушка, её нужно заменить реальным URL после создания сервера.

## Переменные окружения
| Переменная | Назначение |
|---|---|
| `base_url` | URL Mock Server |
| `item_id` | ID элемента коллекции для PATCH/DELETE |
| `category_id` | ID категории |
| `collection_type_id` | ID типа коллекции |
| `status_id` | ID статуса |
| `wishlist_item_id` | ID элемента списка желаемого |

## Контракт API

| Метод | Endpoint | Назначение | Успешный ответ |
|---|---|---|---|
| GET | `/items` | Получить элементы | 200 |
| POST | `/items` | Создать элемент | 201 |
| PATCH | `/items/{item_id}` | Обновить поля элемента | 200 |
| DELETE | `/items/{item_id}` | Удалить элемент | 204 |
| GET | `/categories` | Получить категории | 200 |
| GET | `/collection-types` | Получить типы коллекций | 200 |
| GET | `/statuses` | Получить статусы | 200 |
| GET | `/wishlist` | Получить список желаемого | 200 |
| POST | `/wishlist` | Добавить элемент в список желаемого | 201 |

## Проверки Postman
Для запросов настроены JavaScript-тесты во вкладке **Scripts → Post-response**: HTTP-статус, тип и структура JSON, обязательные поля, идентификатор созданной записи, корректность приоритета wishlist. Результаты отображаются во вкладке **Test Results**.

## Ограничения и ошибки
Модель БД задаёт ограничения: непустые `title` и `author_publisher`, рейтинг от 0 до 10, допустимые значения состояния предмета (`new`, `excellent`, `good`, `fair`, `poor`), приоритет wishlist (`low`, `medium`, `high`), уникальность ISBN/штрихкода. Реальная серверная валидация в проекте пока не реализована. Для демонстрации ошибок можно добавить Examples с кодами 400 (ошибка данных), 404 (элемент не найден) и 409 (конфликт уникального ISBN), но они будут имитацией поведения API.

## Файлы
- `postman/Smart-Collection-API.postman_collection.json` — коллекция запросов, тестов и примеров ответов.
- `postman/Smart-Collection-Local.postman_environment.json` — окружение.
- `docs/api/README.md` — данная документация.
