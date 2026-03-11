-- 1. Liệt kê tất cả sách kèm tên thể loại
SELECT Book.book_name, Category.category_name
FROM Book, Category
WHERE Book.category_id = Category.category_id

-- 2. Liệt kê các sách và tác giả của chúng
SELECT Book.book_name, Author.author_name
FROM Book, Author, Book_Author
WHERE Book_Author.book_id = Book.book_id
AND Book_Author.author_id = Author.author_id

-- 3. Tìm các phiếu mượn chưa trả
SELECT * FROM Borrow
WHERE return_date IS NULL

-- 4. Liệt kê các sách đang được mượn trong mỗi phiếu
SELECT Borrow.borrow_id, Book.book_name
FROM Borrow, Book, Borrow_Detail
WHERE Borrow.borrow_id = Borrow_Detail.borrow_id
AND Borrow_Detail.book_id = Book.book_id

-- 5. Tìm sách được mượn nhiều nhất
SELECT COUNT(*), Book.book_name
FROM Book, Borrow_Detail
WHERE Book.book_id = Borrow_Detail.book_id
GROUP BY Book.book_id
ORDER BY COUNT(*)