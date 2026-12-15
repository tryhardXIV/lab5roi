INSERT INTO books (title, author_id, category_id, price, stock)
SELECT 'Тестова книга ' || i, (i % 10) + 1, (i % 10) + 1,
       100 + (i % 900), (i % 50) + 1
FROM generate_series(1, 10000) AS i;
ANALYZE books;
SELECT COUNT(*) FROM books;
