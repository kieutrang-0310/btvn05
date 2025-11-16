create table customer(
customer_id int primary key,
customer_name varchar(255),
customer_email varchar(255),
customer_number varchar(15),
customer_registrationdate date 
);

insert into customer(customer_id, customer_name, customer_email, customer_number, customer_registrationdate)
values 
(1,'nguyễn văn an','an.nguyen@email.com', '0901234567', '2023-10-25'),
(2,'trần thị bình','binh.tran@gmail.com', '0912345678', '2023-10-26'),
(3,'lê minh cường','cuong.le@email.com', '0987654321', '2023-11-01');
-- thêm một khách hàng mới 
insert into customer(customer_id, customer_name, customer_email, customer_number, customer_registrationdate)
values 
(4,'Phạm thị dung','dung.pham@email.com','0934567890', '2023-11-02'),
(5,'Hoàng văn em','em.hoang@email.com', '0945678901', '2023-11-03');
select * from customer;
select customer_name , customer_email from customer;











 