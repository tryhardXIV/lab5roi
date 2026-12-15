INSERT INTO books (title, author_id, category_id, price, stock)
VALUES ('Перевірка тригера', 1, 1, 350, 20);
UPDATE books SET price = 450 WHERE title = 'Перевірка тригера';
SELECT * FROM books_log ORDER BY id;
