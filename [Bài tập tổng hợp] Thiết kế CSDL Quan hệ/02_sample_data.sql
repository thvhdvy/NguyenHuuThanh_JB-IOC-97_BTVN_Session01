-- 1. Insert dữ liệu cho bảng Category
INSERT INTO Category (category_name, description) VALUES
('Khoa học', 'Sách khoa học'),
('Công nghệ', 'Sách công nghệ thông tin'),
('Văn học', 'Tiểu thuyết và truyện'),
('Kinh tế', 'Sách kinh doanh'),
('Lịch sử', 'Sách lịch sử thế giới'),
('Tâm lý', 'Sách tâm lý học'),
('Thiếu nhi', 'Sách cho trẻ em'),
('Ngoại ngữ', 'Sách học ngoại ngữ'),
('Giáo trình', 'Giáo trình đại học'),
('Kỹ năng', 'Sách phát triển bản thân');

-- 2. Insert dữ liệu cho bảng Author
INSERT INTO Author (author_name, biography) VALUES
('Nguyễn Nhật Ánh','Nhà văn Việt Nam'),
('Dan Brown','Tác giả tiểu thuyết trinh thám'),
('J.K. Rowling','Tác giả Harry Potter'),
('Yuval Noah Harari','Nhà sử học'),
('Stephen Hawking','Nhà vật lý'),
('Robert Kiyosaki','Tác giả tài chính'),
('Dale Carnegie','Tác giả kỹ năng sống'),
('Malcolm Gladwell','Nhà báo và tác giả'),
('Mark Manson','Tác giả self help'),
('George Orwell','Nhà văn Anh');

-- 3. Insert dữ liệu cho bảng Library_User
INSERT INTO Library_User (user_name, user_dob, user_address, user_phone) VALUES
('Nguyen Van A','2000-01-10','HCM','0900000001'),
('Tran Thi B','1999-03-21','HCM','0900000002'),
('Le Van C','2001-07-12','Ha Noi','0900000003'),
('Pham Thi D','2000-09-09','Da Nang','0900000004'),
('Hoang Van E','1998-11-15','Can Tho','0900000005'),
('Vo Thi F','2002-05-20','Hue','0900000006'),
('Bui Van G','2001-04-02','Hai Phong','0900000007'),
('Dang Thi H','2000-08-14','HCM','0900000008'),
('Nguyen Van I','1997-12-25','Ha Noi','0900000009'),
('Tran Van K','1999-06-30','Da Nang','0900000010');

-- 4. Insert dữ liệu cho bảng Book
INSERT INTO Book (book_name, publication_year, stock, category_id) VALUES
('Dac Nhan Tam',1936,10,10),
('Harry Potter',1997,15,3),
('Nguon Goc Loai Nguoi',2011,7,5),
('The Da Vinci Code',2003,8,3),
('Lich Su Thoi Gian',1988,5,1),
('Cha Giau Cha Ngheo',1997,12,4),
('1984',1949,6,3),
('Atomic Habits',2018,9,10),
('Tam Ly Hoc Dam Dong',1895,4,6),
('Clean Code',2008,10,2);

-- 5. Insert dữ liệu cho bảng Book_Author
INSERT INTO Book_Author VALUES
(1,7),
(2,3),
(3,4),
(4,2),
(5,5),
(6,6),
(7,10),
(8,9),
(9,8),
(10,8);

-- 6. Insert dữ liệu cho bảng Borrow
INSERT INTO Borrow (borrow_date, due_date, user_id) VALUES
('2025-03-01','2025-03-10',1),
('2025-03-02','2025-03-11',2),
('2025-03-03','2025-03-12',3),
('2025-03-04','2025-03-13',4),
('2025-03-05','2025-03-14',5),
('2025-03-06','2025-03-15',6),
('2025-03-07','2025-03-16',7),
('2025-03-08','2025-03-17',8),
('2025-03-09','2025-03-18',9),
('2025-03-10','2025-03-19',10);

-- 7. Insert dữ liệu cho bản Borrow_Detail
INSERT INTO Borrow_Detail VALUES
(1,1,1),
(2,2,1),
(3,3,2),
(4,4,1),
(5,5,1),
(6,6,1),
(7,7,2),
(8,8,1),
(9,9,1),
(10,10,1);

