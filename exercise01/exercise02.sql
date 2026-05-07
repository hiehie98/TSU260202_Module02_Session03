USE session03;

CREATE TABLE books(
	book_id INT PRIMARY KEY,
    book_name VARCHAR(150) NOT NULL,
    author VARCHAR(150) NOT NULL
);

CREATE TABLE readers(
	reader_id INT PRIMARY KEY,
    reader_name VARCHAR(150) NOT NULL,
    phone_number VARCHAR(12),
    address VARCHAR(150)
);

CREATE TABLE borrowings(
	borrow_id INT PRIMARY KEY,
    book_id INT,
    reader_id INT, 
    borrow_date DATE,
    due_date DATE,
		FOREIGN KEY (book_id) REFERENCES books(book_id),
        FOREIGN KEY (reader_id) REFERENCES readers(reader_id)
);

SELECT * FROM books;
SELECT * FROM readers;
SELECT * FROM borrowings;

ALTER TABLE borrowings
MODIFY borrow_date DATE NOT NULL;

ALTER TABLE borrowings
MODIFY due_date DATE NOT NULL