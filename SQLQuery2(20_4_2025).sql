CREATE DATABASE [db_ql_cuahangdochoi1]
 use db_ql_cuahangdochoi
 GO
 --sp_help HOADON;
 
use db_ql_cuahangdochoi1
GO
CREATE TABLE [dbo].[NHACUNGCAP](
	[MaNCC] [int] NOT NULL PRIMARY KEY Identity(1,1),
	[TenNCC] [nvarchar](50) NULL,
	[DiaChi] [nvarchar](100) NULL,
	[SDT] [NVARCHAR](15) NULL,
)
GO


GO
CREATE TABLE [dbo].[NHANVIEN](
	[MaNV] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[TaiKhoan] [nvarchar](50) NOT NULL,
	[Matkhau] [nvarchar](50) NOT NULL,	
	[HoNV] [nvarchar](50) NULL,
	[TenNV] [nvarchar](50) NULL,
	[Vaitro] [nvarchar] (10) Null,
	[NgaySinh] [datetime] NULL,
	[DiaChi] [nvarchar](100) NULL,
	[GioiTinh] [char](3) NULL,
	[SDT] [NVARCHAR](15) NULL
	
)

GO

GO
CREATE TABLE [dbo].[SANPHAM](
	[MaSP] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[TenSP] [nvarchar](50) NULL ,
	[LoaiSP] [nvarchar](50) NULL,
	[DonGia] [money] NULL,
	[SLTon] [int] NULL,
	[MoTa] [nvarchar](100) NULL,
	
)
go


go
CREATE TABLE [dbo].[HOADON](
	[MaHD] [int] NOT NULL PRIMARY KEY Identity(1,1),
	[NgayLapHD] [date] NULL,
	[TrangThai] [nvarchar](10) NULL,
	[MaNV] [int] NOT NULL,
)
GO



go
CREATE TABLE [dbo].[CTHD](
	[MaHD] [int] NOT NULL,
	[MaSP] [int] NOT NULL,
	[SL] [int] NULL,
	[DonGia] [money] NULL,
	[ThanhTien] [money] NULL,
    PRIMARY KEY(MAHD, MASP),
)
GO


GO


GO
CREATE TABLE [dbo].[NHAPHANG](
	[MaNhapHang] [int] NOT NULL PRIMARY KEY Identity(1,1),
	[NgayNhapHang] [date] NULL,
	[MaNV] [int] NOT NULL,
	[MaNCC] [int] NOT NULL,
) 
GO


GO
CREATE TABLE [dbo].[CTHDNHAP](
	[MaNhapHang] [int] NOT NULL,
	[MaSP] [int] NOT NULL,
	[DonGiaHang] [money] NULL,
	[SLHang] [int] NULL,
	[TongTienHang] [money] NULL,
	PRIMARY KEY (MaNhapHang, MaSP),
)
GO

 use db_ql_cuahangdochoi1
--FOREIGN KEY
--FORREIGN KEY bảng NHAPHANG 1
ALTER TABLE NHAPHANG
ADD CONSTRAINT FK_NH
FOREIGN KEY (MaNCC)
REFERENCES NHACUNGCAP(MaNCC)
GO

--FORREIGN KEY bảng NHAPHANG 2
ALTER TABLE NHAPHANG
ADD CONSTRAINT FK_NV
FOREIGN KEY (MaNV)
REFERENCES NHANVIEN(MaNV)
GO

--FORREIGN KEY bảng HOADON
ALTER TABLE HOADON
ADD CONSTRAINT FK_HD
FOREIGN KEY (MaNV)
REFERENCES NHANVIEN(MaNV)
GO

--FORREIGN KEY bảng CTHD 1
ALTER TABLE CTHD
ADD CONSTRAINT FK_MAHD
FOREIGN KEY (MaHD)
REFERENCES HOADON(MAHD)
GO

--FORREIGN KEY bảng CTHD 2
ALTER TABLE CTHD
ADD CONSTRAINT FK_MASP
FOREIGN KEY (MaSP)
REFERENCES SANPHAM(MaSP)
GO

--FORREIGN KEY bảng CTHDNHAP 1
ALTER TABLE CTHDNHAP
ADD CONSTRAINT FK_MANH
FOREIGN KEY (MaNhapHang)
REFERENCES NHAPHANG(MaNhapHang)
GO

--FORREIGN KEY bảng CTHDNHAP 2
ALTER TABLE CTHDNHAP
ADD CONSTRAINT FK_MASANPHAM
FOREIGN KEY (MaSP)
REFERENCES SANPHAM(MaSP)
GO


