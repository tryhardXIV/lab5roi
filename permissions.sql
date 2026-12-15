-- Replace placeholder with a private password before running on a new installation.
CREATE USER bookstore_reader WITH PASSWORD 'YOUR_PASSWORD';
GRANT CONNECT ON DATABASE bookstore_lab5 TO bookstore_reader;
GRANT USAGE ON SCHEMA public TO bookstore_reader;
GRANT SELECT ON books, authors, categories TO bookstore_reader;
REVOKE INSERT, UPDATE, DELETE ON books FROM bookstore_reader;
