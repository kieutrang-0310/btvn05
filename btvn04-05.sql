create table Nhanvien(
nhanvien_id varchar(10) primary key,
nhanvien_hoten varchar(255),
nhanvien_phongban varchar(100),
nhanvien_chucvu varchar(100),
nhanvien_namsinh int
);

insert into nhanvien( nhanvien_id, nhanvien_hoten, nhanvien_phongban, nhanvien_chucvu, nhanvien_namsinh) 
values
('NV01', 'Trần Văn Mạnh', 'kinh doanh', 'nhân viên', '1995'),
('NV02', 'Lê Thị Hoa', 'marketing', 'trưởng phòng', ' 1990'),
('NV03', 'Nguyễn Anh Dũng', 'Kinh doanh', 'Nhân viên', '1998'),
('NV04', 'Phạm Thị Lan', 'nhân sự', 'chuyên viên', '1992'),
('NV05', 'Hoàng Minh Tuấn', 'Kỹ thuật', 'trưởng phòng', '1991');

select nhanvien_phongban, nhanvien_namsinh
from nhanvien
where nhanvien_phongban='kinh doanh' and nhanvien_namsinh<1996;

select nhanvien_phongban
from nhanvien
where nhanvien_phongban <> 'kỹ thuật' ;

select nhanvien_chucvu
from nhanvien
where nhanvien_chucvu='trưởng phòng' or nhanvien_chucvu='trưởng nhóm' ;

select nhanvien_phongban , nhanvien_chucvu
from nhanvien
where nhanvien_phongban='Marketing' and nhanvien_chucvu='trưởng phòng' ;





