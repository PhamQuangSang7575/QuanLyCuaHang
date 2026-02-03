use db_ql_cuahangdochoi

insert into NHANVIEN ([TaiKhoan],[Matkhau],[HoNV],[TenNV],[Vaitro],[NgaySinh],[DiaChi],[GioiTinh],[SDT]) 
Values (N'0306231262',N'0306231262',N'Lưu Nguyễn',N'Quốc Việt',N'admin','2005-10-28',N'TPHCM','nam',N'0937432156')

insert into NHANVIEN ([TaiKhoan],[Matkhau],[HoNV],[TenNV],[Vaitro],[NgaySinh],[DiaChi],[GioiTinh],[SDT]) 
Values (N'123',N'123',N'Nguyễn Minh',N'Xuân',N'staff','2005-5-4',N'89/3 Pasteur Quận 1','nữ',N'0917364776')

insert into NHANVIEN ([TaiKhoan],[Matkhau],[HoNV],[TenNV],[Vaitro],[NgaySinh],[DiaChi],[GioiTinh],[SDT]) 
Values (N'0306',N'0306',N'Phạm Quang',N'Sang',N'admin','2005-9-8',N'B7/2 Bình Chánh','nam',N'0937354322')


use db_ql_cuahangdochoi1

go
insert into SANPHAM ([TenSP], [LoaiSP] ,[DonGia] ,[SLTon] ,[MoTa])
Values (N'Xe RC',N'1','790000','22',N'Xe R/C mercedes đồ chơi')

insert into SANPHAM ([TenSP], [LoaiSP] ,[DonGia] ,[SLTon] ,[MoTa])
Values (N'Con Quay',N'2','92000','17',N'con Quay BX-31 booster vol 3 đồ chơi')

insert into SANPHAM ([TenSP], [LoaiSP] ,[DonGia] ,[SLTon] ,[MoTa])
Values (N'Búp bê Sparkle',N'Honkai','250000','10',N'Búp bê từ Honkai SR')

use db_ql_cuahangdochoi1
insert into NHACUNGCAP ([TenNCC], [DiaChi], [SDT])
Values (N'Thảo Quyên',N'Huyện Bình Chánh', N'0912433122')

insert into NHACUNGCAP ([TenNCC], [DiaChi], [SDT])
Values (N'Thế Minh Quân',N'Đường Trần Hưng Đạo', N'0937685432')
