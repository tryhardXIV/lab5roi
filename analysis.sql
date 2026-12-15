-- Run separately before and after creating indexes.
EXPLAIN ANALYZE SELECT * FROM books WHERE price = 500;
EXPLAIN ANALYZE SELECT * FROM books WHERE title = 'Тестова книга 5000';
EXPLAIN ANALYZE SELECT * FROM books WHERE author_id = 5;
