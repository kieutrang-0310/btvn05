create table customer1(
    Customer1_ID  INT primary key,
	full_name VARCHAR ( 255 ),
    Email VARCHAR ( 255 ),
    registration_date date,
    City VARCHAR ( 100 ),
    customer1_status VARCHAR ( 50 )  
);
Insert into customer1(Customer1_id, full_name, email, registration_date, city, customer1_status)
values
( 1 ,  'Nguyễn Văn An' ,  'an.nguyen@email.com' ,  '2023-01-15' ,  'Hồ Chí Minh' ,  'Hoạt động' ),
( 2 ,  'Trần Thị Ba' ,  'ba.tran@email.com' ,  '2023-02-20' ,  'Hà Nội' ,  'Hoạt động' ),
( 3 ,  'Lê Văn Cường' ,  'cường.le@email.com' ,  '2023-02-25' ,  'Đà Nẵng' ,  'Không hoạt động' ),
( 4 ,  'Phạm Thị Dung' ,  'dung.pham@email.com' ,  '2023-03-10' ,  'Hà Nội' ,  'Tiềm năng' ),
( 5 ,  'Hoàng Văn Em' ,  'em.hoang@email.com' ,  '2023-04-01' ,  'Hồ Chí Minh' ,  'Hoạt động' );
 
 select * from customer1 ;
 Insert into customer1(Customer1_id, full_name, email, registration_date, city, customer1_status)
values
(6, 'Lý Thị Giang','giang.ly@email.com', '2023-05-20','Cần Thơ', 'Tiềm năng');
  
SELECT full_name, email
FROM customer1;
SELECT DISTINCT city
FROM customer1;
SELECT *
FROM customer1
WHERE city = 'Hà Nội';
SELECT *
FROM customer1
WHERE city = 'Hồ Chí Minh'
AND customer1_status = 'Hoạt động';
  
UPDATE customer1
SET customer1_status = 'Đang hoạt động'
WHERE customer1_id = 3;
SELECT *
FROM customer1
WHERE customer1_id = 3;
DELETE FROM customer1
WHERE customer1_id = 4;
