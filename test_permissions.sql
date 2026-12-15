-- Execute each block separately.
SET ROLE bookstore_reader;
SELECT * FROM books LIMIT 5;
RESET ROLE;

-- Expected error: SQLSTATE 42501.
SET ROLE bookstore_reader;
UPDATE books SET price = 500 WHERE id = 1;

-- Execute separately after the expected error.
ROLLBACK;
RESET ROLE;
SELECT current_user;
