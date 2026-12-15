CREATE TABLE books_log (
    id SERIAL PRIMARY KEY,
    book_id INTEGER,
    operation VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE OR REPLACE FUNCTION log_book_changes()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO books_log (book_id, operation)
    VALUES (NEW.id, TG_OP);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_books_log
AFTER INSERT OR UPDATE ON books
FOR EACH ROW
EXECUTE FUNCTION log_book_changes();
