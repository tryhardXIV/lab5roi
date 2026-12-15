CREATE INDEX idx_books_price ON books(price);
CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_books_author_id ON books(author_id);
ANALYZE books;
