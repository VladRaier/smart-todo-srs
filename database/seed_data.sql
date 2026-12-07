-- Demo data for database/schema.sql. Run after schema.sql.
PRAGMA foreign_keys = ON;

INSERT INTO collection_types (name) VALUES
    ('Книги'), ('Винил'), ('Фильмы'), ('Игры');

INSERT INTO statuses (code, name) VALUES
    ('in_collection', 'В коллекции'),
    ('sold', 'Продано'),
    ('searching', 'В поиске'),
    ('loaned', 'Одолжено');

INSERT INTO categories (name, description) VALUES
    ('Фантастика', 'Научная и приключенческая фантастика'),
    ('Музыка', 'Музыкальные издания'),
    ('Экшен', 'Экшен и приключения'),
    ('Классика', 'Классические произведения');

INSERT INTO items
    (title, collection_type_id, author_publisher, release_year, condition,
     rating, notes, status_id, borrowed_to, barcode_isbn)
VALUES
    ('Дюна', 1, 'Фрэнк Герберт / издательство АСТ', 1965, 'good',
     9, 'Первый том цикла', 1, NULL, '9785171144363'),
    ('Discovery', 2, 'Daft Punk / Virgin Records', 2001, 'excellent',
     10, 'Виниловое издание', 1, NULL, NULL),
    ('Top Gun', 3, 'Paramount Pictures', 1986, 'good',
     8, 'Коллекционное издание', 1, NULL, NULL),
    ('The Witcher 3: Wild Hunt', 4, 'CD Projekt', 2015, 'excellent',
     10, 'Издание для ПК', 3, NULL, NULL),
    ('Foundation', 1, 'Айзек Азимов / издательство Азбука', 1951, NULL,
     NULL, 'Добавить в список покупок', 3, NULL, '9785170908103'),
    ('Kind of Blue', 2, 'Miles Davis / Columbia Records', 1959, 'good',
     9, NULL, 4, 'Алексей', NULL);

INSERT INTO item_categories (item_id, category_id) VALUES
    (1, 1), (1, 4), (2, 2), (3, 3), (4, 3), (5, 1), (6, 2);

INSERT INTO wishlist (item_id, priority, note) VALUES
    (4, 'high', 'Найти физическое коллекционное издание'),
    (5, 'medium', 'Предпочтительно в хорошем состоянии');
