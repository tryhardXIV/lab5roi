CREATE VIEW view_books_catalog AS
SELECT b.id, b.title, a.full_name AS author, c.name AS category, b.price, b.stock
FROM books b
JOIN authors a ON b.author_id = a.id
JOIN categories c ON b.category_id = c.id;
SELECT * FROM view_books_catalog LIMIT 10;
