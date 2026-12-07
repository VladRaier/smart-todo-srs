-- SQLite schema for the Smart Collection application.
-- Target: SQLite 3. Enable foreign-key enforcement for every connection.
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS collection_types (
    collection_type_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS statuses (
    status_id INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE IF NOT EXISTS items (
    item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL CHECK (length(trim(title)) > 0),
    collection_type_id INTEGER NOT NULL,
    author_publisher TEXT NOT NULL CHECK (length(trim(author_publisher)) > 0),
    release_year INTEGER CHECK (release_year IS NULL OR release_year BETWEEN 1 AND 9999),
    condition TEXT CHECK (condition IS NULL OR condition IN ('new', 'excellent', 'good', 'fair', 'poor')),
    rating INTEGER CHECK (rating IS NULL OR rating BETWEEN 0 AND 10),
    notes TEXT,
    status_id INTEGER NOT NULL,
    borrowed_to TEXT,
    barcode_isbn TEXT UNIQUE,
    cover_image_path TEXT,
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    updated_at TEXT NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (collection_type_id) REFERENCES collection_types(collection_type_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (status_id) REFERENCES statuses(status_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CHECK (borrowed_to IS NULL OR length(trim(borrowed_to)) > 0)
);

-- A collection item may belong to multiple categories and a category may
-- contain multiple items: the composite key prevents duplicate assignments.
CREATE TABLE IF NOT EXISTS item_categories (
    item_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,
    PRIMARY KEY (item_id, category_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

-- Wishlist details extend an item rather than duplicating its title/type data.
CREATE TABLE IF NOT EXISTS wishlist (
    item_id INTEGER PRIMARY KEY,
    priority TEXT NOT NULL DEFAULT 'medium'
        CHECK (priority IN ('low', 'medium', 'high')),
    added_at TEXT NOT NULL DEFAULT (datetime('now')),
    note TEXT,
    FOREIGN KEY (item_id) REFERENCES items(item_id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_items_type ON items(collection_type_id);
CREATE INDEX IF NOT EXISTS idx_items_status ON items(status_id);
CREATE INDEX IF NOT EXISTS idx_items_title ON items(title);
CREATE INDEX IF NOT EXISTS idx_items_created_at ON items(created_at);
CREATE INDEX IF NOT EXISTS idx_item_categories_category ON item_categories(category_id);
CREATE INDEX IF NOT EXISTS idx_wishlist_priority ON wishlist(priority);

-- Keep updated_at current when an item is modified.
CREATE TRIGGER IF NOT EXISTS trg_items_updated_at
AFTER UPDATE ON items
FOR EACH ROW
WHEN NEW.updated_at = OLD.updated_at
BEGIN
    UPDATE items SET updated_at = datetime('now') WHERE item_id = NEW.item_id;
END;
