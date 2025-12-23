-- =============================================
-- Script tạo database và seed data từ đầu
-- Chạy script này để tạo toàn bộ database và dữ liệu mẫu
-- =============================================

-- Xóa database nếu tồn tại và tạo mới
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'baitapdb')
BEGIN
    ALTER DATABASE baitapdb SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE baitapdb;
END
GO

CREATE DATABASE baitapdb;
GO

USE baitapdb;
GO

-- =============================================
-- TẠO CÁC BẢNG
-- =============================================

-- Bảng DanhMucs
CREATE TABLE DanhMucs (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    MaDanhMuc NVARCHAR(50) NOT NULL,
    TenDanhMuc NVARCHAR(200) NOT NULL,
    LoaiDanhMuc NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(MAX) NULL,
    IsActive BIT NOT NULL DEFAULT 1
);
GO

CREATE UNIQUE INDEX IX_DanhMucs_MaDanhMuc ON DanhMucs(MaDanhMuc);
GO

-- Bảng Users
CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(100) NOT NULL,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(50) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

CREATE UNIQUE INDEX IX_Users_Username ON Users(Username);
GO

-- Bảng CanBos
CREATE TABLE CanBos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    MaSoCB NVARCHAR(50) NOT NULL,
    HoTen NVARCHAR(200) NOT NULL,
    GioiTinh NVARCHAR(10) NOT NULL,
    NgaySinh DATETIME2 NOT NULL,
    TinhId INT NULL,
    XaId INT NULL,
    DanTocId INT NULL,
    TonGiaoId INT NULL,
    SoDienThoai NVARCHAR(50) NULL,
    TrinhDoChuyenMonId INT NULL,
    TrinhDoLLCTId INT NULL,
    DonViCongTac NVARCHAR(500) NULL,
    ChucVuId INT NULL,
    CapBacId INT NULL,
    HeSoLuong DECIMAL(18,2) NULL,
    ChucDanhId INT NULL,
    HocHamId INT NULL,
    HocViId INT NULL,
    LinhVucGiangDay NVARCHAR(500) NULL,
    NamGanNhatBaiGioDayGioi INT NULL,
    CONSTRAINT FK_CanBos_Tinh FOREIGN KEY (TinhId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_Xa FOREIGN KEY (XaId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_DanToc FOREIGN KEY (DanTocId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_TonGiao FOREIGN KEY (TonGiaoId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_TrinhDoChuyenMon FOREIGN KEY (TrinhDoChuyenMonId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_TrinhDoLLCT FOREIGN KEY (TrinhDoLLCTId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_ChucVu FOREIGN KEY (ChucVuId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_CapBac FOREIGN KEY (CapBacId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_ChucDanh FOREIGN KEY (ChucDanhId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_HocHam FOREIGN KEY (HocHamId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_CanBos_HocVi FOREIGN KEY (HocViId) REFERENCES DanhMucs(Id)
);
GO

CREATE UNIQUE INDEX IX_CanBos_MaSoCB ON CanBos(MaSoCB);
GO

-- Bảng DeTais
CREATE TABLE DeTais (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    MaSoDT NVARCHAR(50) NOT NULL,
    TenDeTai NVARCHAR(500) NOT NULL,
    DonViChuTri NVARCHAR(MAX) NOT NULL,
    NgayDangKy DATETIME2 NOT NULL,
    CapNhiemVuId INT NOT NULL,
    ChuNhiemId INT NOT NULL,
    ThoiGianThucHien INT NOT NULL,
    SoQuyetDinhGiao NVARCHAR(500) NULL,
    CONSTRAINT FK_DeTais_CapNhiemVu FOREIGN KEY (CapNhiemVuId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_DeTais_ChuNhiem FOREIGN KEY (ChuNhiemId) REFERENCES CanBos(Id)
);
GO

CREATE UNIQUE INDEX IX_DeTais_MaSoDT ON DeTais(MaSoDT);
GO

-- Bảng ThanhVienDeTais
CREATE TABLE ThanhVienDeTais (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DeTaiId INT NOT NULL,
    CanBoId INT NOT NULL,
    HocHamId INT NULL,
    HocViId INT NULL,
    TyLeDongGop DECIMAL(5,2) NOT NULL,
    CONSTRAINT FK_ThanhVienDeTais_DeTai FOREIGN KEY (DeTaiId) REFERENCES DeTais(Id) ON DELETE CASCADE,
    CONSTRAINT FK_ThanhVienDeTais_CanBo FOREIGN KEY (CanBoId) REFERENCES CanBos(Id),
    CONSTRAINT FK_ThanhVienDeTais_HocHam FOREIGN KEY (HocHamId) REFERENCES DanhMucs(Id),
    CONSTRAINT FK_ThanhVienDeTais_HocVi FOREIGN KEY (HocViId) REFERENCES DanhMucs(Id)
);
GO

-- Bảng KeHoachNhiemVus
CREATE TABLE KeHoachNhiemVus (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DeTaiId INT NOT NULL,
    NoiDungNhiemVu NVARCHAR(1000) NOT NULL,
    KetQuaCanDat NVARCHAR(MAX) NULL,
    ThoiGianBatDau DATETIME2 NOT NULL,
    ThoiHanHoanThanh DATETIME2 NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL,
    CONSTRAINT FK_KeHoachNhiemVus_DeTai FOREIGN KEY (DeTaiId) REFERENCES DeTais(Id) ON DELETE CASCADE
);
GO

-- Bảng GiaHanTienDos
CREATE TABLE GiaHanTienDos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    KeHoachNhiemVuId INT NOT NULL,
    LanGiaHan INT NOT NULL,
    LyDoGiaHan NVARCHAR(500) NOT NULL,
    ThoiGianGiaHan DATETIME2 NOT NULL,
    NgayTao DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_GiaHanTienDos_KeHoachNhiemVu FOREIGN KEY (KeHoachNhiemVuId) REFERENCES KeHoachNhiemVus(Id) ON DELETE CASCADE
);
GO

-- Bảng HoiDongDanhGias
CREATE TABLE HoiDongDanhGias (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DeTaiId INT NOT NULL,
    TenNhiemVu NVARCHAR(500) NOT NULL,
    NgayDanhGia DATETIME2 NOT NULL,
    CONSTRAINT FK_HoiDongDanhGias_DeTai FOREIGN KEY (DeTaiId) REFERENCES DeTais(Id) ON DELETE CASCADE
);
GO

-- Bảng ThanhVienHoiDongs
CREATE TABLE ThanhVienHoiDongs (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    HoiDongDanhGiaId INT NOT NULL,
    CanBoId INT NOT NULL,
    DonVi NVARCHAR(500) NOT NULL,
    ChucVuId INT NULL,
    ChucDanhTrongHoiDong NVARCHAR(100) NOT NULL,
    CONSTRAINT FK_ThanhVienHoiDongs_HoiDongDanhGia FOREIGN KEY (HoiDongDanhGiaId) REFERENCES HoiDongDanhGias(Id) ON DELETE CASCADE,
    CONSTRAINT FK_ThanhVienHoiDongs_CanBo FOREIGN KEY (CanBoId) REFERENCES CanBos(Id),
    CONSTRAINT FK_ThanhVienHoiDongs_ChucVu FOREIGN KEY (ChucVuId) REFERENCES DanhMucs(Id)
);
GO

-- Bảng KetQuaDanhGias
CREATE TABLE KetQuaDanhGias (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    HoiDongDanhGiaId INT NOT NULL,
    ThanhVienHoiDongId INT NOT NULL,
    KetQua NVARCHAR(50) NOT NULL,
    NgayDanhGia DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_KetQuaDanhGias_HoiDongDanhGia FOREIGN KEY (HoiDongDanhGiaId) REFERENCES HoiDongDanhGias(Id) ON DELETE CASCADE,
    CONSTRAINT FK_KetQuaDanhGias_ThanhVienHoiDong FOREIGN KEY (ThanhVienHoiDongId) REFERENCES ThanhVienHoiDongs(Id)
);
GO

-- =============================================
-- INSERT SEED DATA
-- =============================================

-- Insert DanhMucs
SET IDENTITY_INSERT DanhMucs ON;

INSERT INTO DanhMucs (Id, MaDanhMuc, TenDanhMuc, LoaiDanhMuc, MoTa, IsActive) VALUES
(1, 'TINH001', N'Hà Nội', N'Tỉnh', N'Thủ đô', 1),
(2, 'TINH002', N'Hồ Chí Minh', N'Tỉnh', N'Thành phố Hồ Chí Minh', 1),
(3, 'TINH003', N'Đà Nẵng', N'Tỉnh', N'Thành phố Đà Nẵng', 1),
(4, 'XA001', N'Quận Ba Đình', N'Xã', N'Quận Ba Đình, Hà Nội', 1),
(5, 'XA002', N'Quận 1', N'Xã', N'Quận 1, TP.HCM', 1),
(6, 'DT001', N'Kinh', N'Dân tộc', N'Dân tộc Kinh', 1),
(7, 'DT002', N'Tày', N'Dân tộc', N'Dân tộc Tày', 1),
(8, 'TG001', N'Không', N'Tôn giáo', N'Không theo tôn giáo', 1),
(9, 'TG002', N'Phật giáo', N'Tôn giáo', N'Phật giáo', 1),
(10, 'TDCM001', N'Tiến sĩ', N'Trình độ chuyên môn', N'Trình độ Tiến sĩ', 1),
(11, 'TDCM002', N'Thạc sĩ', N'Trình độ chuyên môn', N'Trình độ Thạc sĩ', 1),
(12, 'TDCM003', N'Đại học', N'Trình độ chuyên môn', N'Trình độ Đại học', 1),
(13, 'TDLLCT001', N'Cao cấp lý luận chính trị', N'Trình độ LLCT', N'Trình độ cao cấp', 1),
(14, 'TDLLCT002', N'Trung cấp lý luận chính trị', N'Trình độ LLCT', N'Trình độ trung cấp', 1),
(15, 'CV001', N'Cục trưởng', N'Chức vụ', N'Chức vụ Cục trưởng', 1),
(16, 'CV002', N'Phó Cục trưởng', N'Chức vụ', N'Chức vụ Phó Cục trưởng', 1),
(17, 'CV003', N'Trưởng phòng', N'Chức vụ', N'Chức vụ Trưởng phòng', 1),
(18, 'CB001', N'Đại tá', N'Cấp bậc', N'Cấp bậc Đại tá', 1),
(19, 'CB002', N'Thượng tá', N'Cấp bậc', N'Cấp bậc Thượng tá', 1),
(20, 'CB003', N'Trung tá', N'Cấp bậc', N'Cấp bậc Trung tá', 1),
(21, 'CD001', N'Giáo sư', N'Chức danh', N'Chức danh Giáo sư', 1),
(22, 'CD002', N'Phó Giáo sư', N'Chức danh', N'Chức danh Phó Giáo sư', 1),
(23, 'HH001', 'GS', N'Học hàm', N'Học hàm Giáo sư', 1),
(24, 'HH002', 'PGS', N'Học hàm', N'Học hàm Phó Giáo sư', 1),
(25, 'HV001', 'TS', N'Học vị', N'Học vị Tiến sĩ', 1),
(26, 'HV002', 'ThS', N'Học vị', N'Học vị Thạc sĩ', 1),
(27, 'CNV001', N'Cấp Học viện', N'Cấp nhiệm vụ', N'Cấp Học viện', 1),
(28, 'CNV002', N'Cấp Bộ', N'Cấp nhiệm vụ', N'Cấp Bộ', 1),
(29, 'CNV003', N'Cấp Quốc gia', N'Cấp nhiệm vụ', N'Cấp Quốc gia', 1);

SET IDENTITY_INSERT DanhMucs OFF;
GO

-- Insert Users
SET IDENTITY_INSERT Users ON;

INSERT INTO Users (Id, Username, Password, Role, CreatedAt) VALUES
(1, 'admin', 'admin123', 'Admin', GETDATE()),
(2, 'user', 'user123', 'User', GETDATE());

SET IDENTITY_INSERT Users OFF;
GO

-- Insert CanBos
INSERT INTO CanBos (MaSoCB, HoTen, GioiTinh, NgaySinh, TinhId, XaId, DanTocId, TonGiaoId, SoDienThoai, TrinhDoChuyenMonId, TrinhDoLLCTId, DonViCongTac, ChucVuId, CapBacId, HeSoLuong, ChucDanhId, HocHamId, HocViId, LinhVucGiangDay, NamGanNhatBaiGioDayGioi) VALUES
('CB001', N'Nguyễn Văn A', N'Nam', '1980-01-15', 1, 4, 6, 8, '0912345678', 10, 13, N'Khoa Công nghệ thông tin', 15, 18, 6.5, 21, 23, 25, N'Công nghệ thông tin', 2023),
('CB002', N'Trần Thị B', N'Nữ', '1985-03-20', 2, 5, 6, 9, '0987654321', 11, 14, N'Khoa Kinh tế', 16, 19, 5.8, 22, 24, 25, N'Kinh tế học', 2024),
('CB003', N'Lê Văn C', N'Nam', '1975-06-10', 1, 4, 6, 8, '0901234567', 10, 13, N'Khoa Quân sự', 15, 18, 7.2, 21, 23, 25, N'Quân sự', 2022),
('CB004', N'Phạm Thị D', N'Nữ', '1988-09-25', 3, NULL, 6, 8, '0976543210', 11, 14, N'Khoa Ngoại ngữ', 17, 20, 5.5, 22, 24, 26, N'Tiếng Anh', 2023),
('CB005', N'Hoàng Văn E', N'Nam', '1982-12-05', 2, 5, 6, 9, '0965432109', 10, 13, N'Khoa Chính trị', 15, 18, 6.8, 21, 23, 25, N'Chính trị học', 2024);
GO

-- Insert DeTais
INSERT INTO DeTais (MaSoDT, TenDeTai, DonViChuTri, NgayDangKy, CapNhiemVuId, ChuNhiemId, ThoiGianThucHien, SoQuyetDinhGiao) VALUES
('DT001', N'Nghiên cứu ứng dụng AI trong giáo dục', N'Học viện Kỹ thuật Quân sự', '2024-01-15', 27, 1, 12, 'QD001/2024'),
('DT002', N'Phát triển hệ thống quản lý thông minh', N'Học viện Kỹ thuật Quân sự', '2024-02-20', 28, 2, 18, 'QD002/2024'),
('DT003', N'Nghiên cứu an ninh mạng', N'Học viện Kỹ thuật Quân sự', '2024-03-10', 29, 3, 24, 'QD003/2024');
GO

-- Insert ThanhVienDeTais
INSERT INTO ThanhVienDeTais (DeTaiId, CanBoId, HocHamId, HocViId, TyLeDongGop) VALUES
(1, 1, 23, 25, 40.00),
(1, 2, 24, 25, 30.00),
(1, 4, 24, 26, 30.00),
(2, 2, 24, 25, 50.00),
(2, 3, 23, 25, 50.00),
(3, 3, 23, 25, 60.00),
(3, 1, 23, 25, 40.00);
GO

-- Insert KeHoachNhiemVus
INSERT INTO KeHoachNhiemVus (DeTaiId, NoiDungNhiemVu, KetQuaCanDat, ThoiGianBatDau, ThoiHanHoanThanh, TrangThai) VALUES
(1, N'Nghiên cứu tổng quan về AI', N'Hoàn thành báo cáo tổng quan', '2024-01-15', '2024-04-15', N'Đang thực hiện'),
(1, N'Xây dựng mô hình thử nghiệm', N'Có mô hình demo hoạt động', '2024-04-16', '2024-07-16', N'Chưa triển khai'),
(2, N'Phân tích yêu cầu hệ thống', N'Có tài liệu phân tích đầy đủ', '2024-02-20', '2024-05-20', N'Đang thực hiện'),
(3, N'Nghiên cứu các mối đe dọa an ninh', N'Báo cáo đánh giá mối đe dọa', '2024-03-10', '2024-06-10', N'Đang thực hiện');
GO

PRINT 'Database đã được tạo thành công với tất cả dữ liệu mẫu!';
PRINT 'Bạn có thể đăng nhập với:';
PRINT '  - Admin: admin / admin123';
PRINT '  - User: user / user123';
GO

