--  Menggunakan https://supabase.com  => project =>SQL Editor => querry
--  1. Tabel authors    :

CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    birth_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  2. Tabel books      :

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    genre VARCHAR(25),
    price DECIMAL(10, 2) CHECK (price >= 0),
    published_date DATE,
    author_id INTEGER REFERENCES authors(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

--  Data sample :
INSERT INTO authors (name, email, birth_date) VALUES
('Tere Liye', 'tere@example.com', '1979-05-21'),
('Dee Lestari', 'dee@example.com', '1976-01-20'),
('Pramoedya Ananta Toer', 'pram@example.com', '1925-02-06');

INSERT INTO books (title, genre, price, published_date, author_id) VALUES
('Bumi', 'Fantasy', 95000, '2014-01-01', 1),
('Supernova', 'Sci-Fi', 120000, '2001-01-01', 2),
('Bumi Manusia', 'Historical', 110000, '1980-01-01', 3);


--  3. Tampilkan semua data buku dan urutkan berdasarkan published_date dari yg terbaru
SELECT * FROM books ORDER BY published_date DESC;

--  4. Tampilkan semua author yang memiliki birth_date sebelum 1 Januari 1970
SELECT * FROM authors WHERE birth_date < '1970-01-01';

--  5. Tampilkan title dan price dari buku dengan genre = 'Fantasy'
SELECT title, 
price FROM books WHERE genre = 'Fantasy';

--  6. Tampilkan semua buku dengan price lebih dari 120000
SELECT * FROM books WHERE price > 120000;

--  7. Tampilkan title, genre, dan nama author untuk setiap buku
SELECT books.title, books.genre, authors.name AS author_name
FROM books
JOIN authors ON books.author_id = authors.id;

--  8. Tampilkan nama author dan total buku yang telah ditulis oleh masing-masing author
SELECT authors.name, COUNT(books.id) AS total_books
FROM authors
LEFT JOIN books ON authors.id = books.author_id
GROUP BY authors.id, authors.name;

--  9. Tampilkan genre dan rata-rata harga buku pada setiap genre
SELECT genre, AVG(price) AS average_price
FROM books
GROUP BY genre;

--  10.Tampilkan author yang memiliki jumlah buku lebih dari satu
SELECT authors.name, COUNT(books.id) AS total_books
FROM authors
JOIN books ON authors.id = books.author_id
GROUP BY authors.id, authors.name
HAVING COUNT(books.id) > 1;

--  11.Tampilkan nama author, title buku, dan price untuk buku dengan harga paling mahal dari setiap author
SELECT authors.name AS author_name, books.title, books.price
FROM books
JOIN authors ON books.author_id = authors.id
WHERE (books.author_id, books.price) IN (
SELECT author_id, MAX(price)
FROM books
GROUP BY author_id
);

--  12. Tampilkan title, price, dan ranking buku berdasarkan harga dari yang paling mahal ke yang paling murah
SELECT title, price, 
RANK() OVER (ORDER BY price DESC) AS ranking
FROM books
ORDER BY price DESC;