-- 1. Khởi tạo bảng Category
CREATE TABLE Category (
	category_id SERIAL PRIMARY KEY,
	category_name varchar(255) NOT NULL,
	description TEXT
);

-- 2. Khởi tạo bảng Author
CREATE TABLE Author (
	author_id SERIAL PRIMARY KEY,
	author_name varchar(255) not null,
	biography TEXT
);

-- 3. Khởi tạo bảng Book
CREATE TABLE Book (
	book_id SERIAL PRIMARY KEY,
	book_name VARCHAR(255) NOT NULL,
	publication_year INT CHECK (publication_year BETWEEN 1000 AND EXTRACT(YEAR FROM CURRENT_DATE)),
	stock INT NOT NULL CHECK (stock >= 0),
	category_id INT NOT NULL REFERENCES category(category_id)
);

-- 4. Khởi tạo bảng trung gian Book_Author
CREATE TABLE Book_Author (
	book_id INT REFERENCES Book(book_id),
	author_id INT REFERENCES Author(author_id),
	PRIMARY KEY (book_id, author_id)
);

-- 5. Khởi tạo bảng Library_User
CREATE TABLE Library_User(
	user_id SERIAL PRIMARY KEY,
	user_name varchar(255) NOT NULL,
	user_dob DATE,
	user_address TEXT,
	user_phone VARCHAR(20) UNIQUE,
	created_at TIMESTAMP DEFAULT NOW(),
	status VARCHAR(255) DEFAULT'Hoạt động'

);

-- 6. Khởi tạo bảng Borrow
CREATE TABLE Borrow (
	borrow_id SERIAL PRIMARY KEY,
	created_at TIMESTAMP DEFAULT NOW(), --thời gian khởi tạo
	borrow_date DATE DEFAULT CURRENT_DATE, -- thời gian mượn
	due_date DATE CHECK (due_date > borrow_date), --thời hạn trả, kiểm tra lớn hơn thời gian mượn
	return_date DATE CHECK (return_date IS NULL OR return_date >= borrow_date), --thời hạn trả thực tế, kiểm tra lớn hơn thời gian mượn
	total_fine NUMERIC(10, 3) DEFAULT 0,
	status varchar(100) DEFAULT 'Chưa trả',
	user_id INT NOT NULL REFERENCES Library_User(user_id)
);

-- 7. Khởi tạo bảng trung gian Borrow_Detail
CREATE TABLE Borrow_Detail (
	book_id INT NOT NULL REFERENCES Book(book_id),
	borrow_id INT NOT NULL REFERENCES Borrow(borrow_id),
	quantity INT DEFAULT 1,
	PRIMARY KEY (book_id, borrow_id)
);