-- List all books with their authors
SELECT b.title, a.name AS author
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id;

-- List all borrowings with member name + book title
SELECT m.name AS member, b.title AS book, br.borrow_date, br.due_date, br.status
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id;

-- Show all authors in the library system
SELECT author_id, name, bio
FROM authors;

-- List all books along with their authors
SELECT b.book_id,
       b.title AS book_title,
       a.name  AS author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
ORDER BY b.book_id;
