CREATE TABLE SanPham (
    Ma_SP VARCHAR(10),
    Ten_SP VARCHAR(255),
    Danh_Muc VARCHAR(100),
    So_Luong_Ton INT,
    Nha_Cung_Cap VARCHAR(100),
    Ngay_Nhap_Kho DATE,
    Trang_Thai VARCHAR(50)
);
 
INSERT INTO SanPham (Ma_SP, Ten_SP, Danh_Muc, So_Luong_Ton, Nha_Cung_Cap, Ngay_Nhap_Kho, Trang_Thai)
 VALUES
('DB001', 'Nồi chiên không dầu', 'Đồ bếp', 25, 'Sunhouse Group', '2023-03-15', 'Bán chạy'),
('DD002', 'Máy sấy tóc', 'Điện gia dụng', 50, 'Philips VN', '2023-09-05', 'Hàng mới'),
('DB003', 'Bộ dao làm bếp', 'Đồ bếp', 15, 'Elmich', '2023-02-20', 'Bán chạy'),
('TT004', 'Bàn ủi hơi nước', 'Thiết bị tiện ích', 30, 'Philips VN', '2023-08-10', 'Bán chạy'),
('DB005', 'Máy xay sinh tố', 'Đồ bếp', 8, 'Sunhouse Group', '2023-04-01', 'Tồn kho');

update sanpham
set nha_cung_cap = 'Tập đoàn sunhouse'
where nha_cung_cap ='Sunhouse Group';

select danh_muc , ngay_nhap_kho
from sanpham
where danh_muc ='Đồ bếp' and ngay_nhap_kho<'2023-05-01';

update sanpham
set trang_thai ='Xả hàng tồn kho'
where danh_muc ='Đồ bếp' and ngay_nhap_kho<'2023-05-01';

select * from sanpham
where trang_thai='Xả hàng tồn kho' or so_luong_ton<=10;
select * from sanpham
order by so_luong_ton ASC;








 