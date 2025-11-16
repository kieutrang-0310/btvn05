create table Donhang(
Ma_don_hang int primary key,
Ngay_dat_hang date,
Tong_gia_tri int,
Thanh_pho_giao_hang varchar(100)
);
insert into Donhang (ma_don_hang, ngay_dat_hang, Tong_gia_tri, thanh_pho_giao_hang)
values
(101, '2023-10-15',1500000, 'Hà nội'),
(102,'2023-10-18', 800000, 'Đà nẵng'),
(103,'2023-10-20',2200000,'TP.Hồ chí minh'),
(104,'2023-10-22', 750000,'Hà nội'),
(105,'2023-10-25',3100000,'Tp.Hồ Chí minh');

select tong_gia_tri
from Donhang
where tong_gia_tri>1000000;

select * 
from Donhang
where thanh_pho_giao_hang = 'TP. Hồ Chí minh';

select * from Donhang
order by tong_gia_tri DESC ;

select distinct thanh_pho_giao_hang
from Donhang ;









