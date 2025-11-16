create table khachhangthanthiet(
ma_KH int primary key,
ho_ten varchar(255),
thanh_pho varchar(100),
tong_chi_tieu int,
so_don_hang int,
lan_cuoi_mua_hang date
);

INSERT INTO KhachHangThanThiet (Ma_KH, Ho_Ten, Thanh_Pho, Tong_Chi_Tieu, So_Don_Hang, Lan_Cuoi_Mua_Hang)
 VALUES
(1, 'Nguyễn Thị Mai', 'Hà Nội', 15000000, 12, '2023-10-28'),
(2, 'Trần Văn Nam', 'TP. Hồ Chí Minh', 25000000, 20, '2023-10-15'),
(3, 'Lê Minh Anh', 'Hà Nội', 3000000, 2, '2023-10-05'),
(4, 'Phạm Hồng Nhung', 'Đà Nẵng', 8000000, 8, '2023-05-20'),
(5, 'Hoàng Tuấn Kiệt', 'Hà Nội', 18000000, 15, '2023-09-30'),
(6, 'Vũ Bích Phương', 'TP. Hồ Chí Minh', 4500000, 3, '2023-04-11');

select Tong_Chi_Tieu , So_Don_Hang
from KhachHangThanThiet
where Tong_Chi_Tieu >10000000 and So_Don_Hang >=10;
select * from khachhangthanthiet
order by tong_chi_tieu DESC;

select thanh_pho, so_don_hang, Tong_chi_tieu
from khachhangthanthiet
where thanh_pho ='Hà nội' and so_don_hang <5 and tong_chi_tieu >2000000;

select lan_cuoi_mua_hang
from khachhangthanthiet
where lan_cuoi_mua_hang <'2023-09-01';

update khachhangthanthiet
set thanh_pho ='khach_hang_cu'
where lan_cuoi_mua_hang < '2023-09-01';


