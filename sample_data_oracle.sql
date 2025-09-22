-- Insert Authors
INSERT INTO authors (name, bio) VALUES 
('J. K. Rowling', 'Author of Harry Potter series'),
('George R. R. Martin', 'Author of A Song of Ice and Fire'),
('Jane Austen', 'Classic English novelist');

-- Insert Books
INSERT INTO books (title, isbn, publisher, published_year, copies) VALUES
('Harry Potter and the Philosopher''s Stone','9780747532699','Bloomsbury',1997,3),
('A Game of Thrones','9780553103540','Bantam',1996,2),
('Pride and Prejudice','9780141040349','Penguin',1813,4);

-- Link Books and Authors
INSERT INTO book_authors (book_id, author_id) VALUES (1,1);
INSERT INTO book_authors (book_id, author_id) VALUES (2,2);
INSERT INTO book_authors (book_id, author_id) VALUES (3,3);

-- Insert Members
INSERT INTO members (name, email, phone) VALUES
('Rahul Sharma','rahul@example.com','9990001111'),
('Priya Singh','priya@example.com','9988776655');

-- Insert Borrowings
INSERT INTO borrowings (book_id, member_id, borrow_date, due_date, status)
VALUES (1, 1, SYSDATE, SYSDATE+14, 'borrowed');

INSERT INTO borrowings (book_id, member_id, borrow_date, due_date, status)
VALUES (3, 2, SYSDATE, SYSDATE+7, 'borrowed');
