create table book(
book_id varchar(10) primary key,
book_name varchar(255),
book_author varchar(255),
book_genre varchar(100),
book_prive int
);

insert into book(book_id, book_name, book_author, book_genre, book_prive)
values
('SGK01', 'Đắc nhân tâm', 'Dale carnegie', 'kỹ năng sống', 120000),
('SVK02', 'Nhà giả kim', 'Paulo coelho', 'Văn học', 89000),
('STN03', 'Lược sử loài người', 'Yuval noah harari', 'Lịch sử', 150000),
('SKD04', 'Tư duy nhanh và chậm', 'Daniel kahneman', 'Kinh doanh', 99000);
select * from book;
SET SQL_SAFE_UPDATES = 0;
update book
set book_prive = 180000
where book_id ='SKD04';
select * from book;
update book
set book_name ='Paulo coelho'
where book_id ='SVK02';
select * from book;









