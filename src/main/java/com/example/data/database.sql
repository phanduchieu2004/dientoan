-- !Mã số sinh viên bắt đầu bằng số: 20
-- !Mã số giảng viên bắt đầu bằng số: 10
-- !Mã số admin bắt đầu bằng số: 00


-- Tạo bảng tblVien
CREATE TABLE IF NOT EXISTS tblVien (
    IDVien INTEGER PRIMARY KEY AUTOINCREMENT,
    MaVien TEXT NULL,
    TenVien TEXT NULL,
    TenTruongVien TEXT NULL,
    SoDienThoaiVien TEXT NULL,
    EmailVien TEXT NULL,
    NgayThanhLapVien TEXT NULL
);
--Tạo bảng tblKhoa
CREATE TABLE IF NOT EXISTS tblKhoa (
    IDKhoa INTEGER PRIMARY KEY AUTOINCREMENT,
    MaKhoa TEXT NULL,
    TenKhoa TEXT NULL,
    MaVien TEXT NULL,
    TenTruongKhoa TEXT NULL,
    SoDienThoaiKhoa TEXT NULL,
    EmailKhoa TEXT NULL,
    NgayThanhLapKhoa TEXT NULL,
    MoTaKhoa TEXT NULL,
    TrangThaiKhoa TEXT NULL
);
-- Tạo bảng tblNganh
CREATE TABLE IF NOT EXISTS tblNganh (
    IDNganh INTEGER PRIMARY KEY AUTOINCREMENT,
    MaNganh TEXT NULL,
    TenNganh TEXT NULL,
    MaKhoa TEXT NULL,
    MoTaNganh TEXT NULL,
    TrangThaiNganh TEXT NULL
);

-- Tạo bảng tblLop
CREATE TABLE IF NOT EXISTS tblLop (
    IDLop INTEGER PRIMARY KEY AUTOINCREMENT,
    MaLop TEXT NULL,
    KhoaHoc INTEGER NULL,
    TenLop TEXT NULL,
    MaNganh TEXT NULL
);

-- Tạo bảng tblGiangVien
CREATE TABLE IF NOT EXISTS tblGiangVien (
    IDGiangVien INTEGER PRIMARY KEY AUTOINCREMENT,
    MSGV TEXT NULL,
    HoTenGV TEXT NULL,
    NgaySinhGV TEXT NULL,
    GioiTinhGV TEXT NULL,
    QueQuanGV TEXT NULL,
    EmailGV TEXT NULL,
    MaNganh TEXT NULL,
    SoDienThoaiGV TEXT NULL,
    AnhGV TEXT NULL,
    TrangThaiGV TEXT NULL
);
--tblSinhVien
CREATE TABLE IF NOT EXISTS tblSinhVien (
    IDSinhVien INTEGER PRIMARY KEY AUTOINCREMENT,
    MSSV TEXT NULL,
    HoTenSV TEXT NULL,
    NgaySinhSV TEXT NULL,
    GioiTinhSV TEXT NULL,
    QueQuanSV TEXT NULL,
    EmailSV TEXT NULL,
    MaLop TEXT NULL,
    SoDienThoaiSV TEXT NULL,
    AnhSV TEXT NULL,
    TrangThaiSV TEXT NULL
);
--tblHocPhan
CREATE TABLE IF NOT EXISTS tblHocPhan (
    IDHocPhan INTEGER PRIMARY KEY AUTOINCREMENT,
    MaHocPhan TEXT NULL,
    TenHocPhan TEXT NULL,
    SoTinChi INTEGER NULL,
    HocKy INTEGER NULL,
    MaNganh TEXT NULL,
    MoTaHocPhan TEXT NULL
);
--tblLopHocPhan
CREATE TABLE IF NOT EXISTS tblLopHocPhan (
    IDLopHocPhan INTEGER PRIMARY KEY AUTOINCREMENT,
    MaLopHocPhan TEXT NULL,
    TenLopHocPhan TEXT NULL,
    MaHocPhan TEXT NULL,
    MSGV TEXT NULL,
    SoBuoi INTEGER NULL,
    SoTiet INTEGER NULL,
    SoTuanHoc TEXT NULL,
    ThuTiet TEXT NULL,
    PhongHoc TEXT NULL,
    ThoiGianBatDau TEXT NULL,
    ThoiGianKetThuc TEXT NULL,
    ThoiGianHoc TEXT NULL,
    SoLuongToiDa INTEGER NULL,
    TrangThaiLopHocPhan TEXT NULL
);
--tblDangKyHocPhan
CREATE TABLE IF NOT EXISTS tblDangKyHocPhan (
    IDDangKyHocPhan INTEGER PRIMARY KEY AUTOINCREMENT,
    MaDangKyHocPhan TEXT NULL,
    MSSV TEXT NULL,
    MaLopHocPhan TEXT NULL,
    NgayDangKy TEXT NULL,
    TrangThaiDangKyHocPhan TEXT NULL
);
--tblDiemLopHocPhan
CREATE TABLE IF NOT EXISTS tblDiemLopHocPhan (
    IDDiemLopHocPhan INTEGER PRIMARY KEY AUTOINCREMENT,
    MaDiemLopHocPhan TEXT NULL,
    MaDangKyHocPhan INTEGER NULL,
    DiemQuaTrinh REAL NULL,
    DiemThi REAL NULL,
    DiemTongKet REAL NULL,
    XepLoai TEXT NULL
);

--tblDiemDanh 
CREATE TABLE IF NOT EXISTS tblDiemDanh (
    IDDiemDanh INTEGER PRIMARY KEY AUTOINCREMENT,
    MaDiemDanh TEXT NULL,
    MaDangKyHocPhan INTEGER NULL,
    ChuoiDiemDanh TEXT NULL,
    GhiChu TEXT NULL
);
--tblTaiKhoan
CREATE TABLE IF NOT EXISTS tblTaiKhoan (
    IDTaiKhoan INTEGER PRIMARY KEY AUTOINCREMENT,
    MaNguoiDung TEXT NULL,
    MatKhau TEXT NULL,
    ChucVu TEXT NULL,
    TrangThaiTaiKhoan TEXT NULL
);
---- ! Them du lieu
-- Thêm dữ liệu mẫu cho tblVien
INSERT INTO tblVien (MaVien, TenVien, TenTruongVien, SoDienThoaiVien, EmailVien, NgayThanhLapVien) VALUES
('V01', 'Viện Công nghệ', 'Nguyễn Văn A', '0123456789', 'vien1@univ.edu', '01/01/2010'),
('V02', 'Viện Kinh tế', 'Trần Thị B', '0123456790', 'vien2@univ.edu', '02/02/2011'),
('V03', 'Viện Khoa học', 'Lê Văn C', '0123456791', 'vien3@univ.edu', '03/03/2012'),
('V04', 'Viện Ngoại ngữ', 'Phạm Thị D', '0123456792', 'vien4@univ.edu', '04/04/2013'),
('V05', 'Viện Môi trường', 'Hoàng Văn E', '0123456793', 'vien5@univ.edu', '05/05/2014');

-- Thêm dữ liệu mẫu cho tblKhoa
INSERT INTO tblKhoa (MaKhoa, TenKhoa, MaVien, TenTruongKhoa, SoDienThoaiKhoa, EmailKhoa, NgayThanhLapKhoa, MoTaKhoa, TrangThaiKhoa) VALUES
('K01', 'Khoa CNTT', 'V01', 'Nguyễn Văn F', '0987654321', 'khoa1@univ.edu', '01/01/2015', 'Công nghệ thông tin', 'Hoạt động'),
('K02', 'Khoa Kinh tế', 'V02', 'Trần Thị G', '0987654322', 'khoa2@univ.edu', '02/02/2016', 'Kinh tế học', 'Hoạt động'),
('K03', 'Khoa Sinh học', 'V03', 'Lê Văn H', '0987654323', 'khoa3@univ.edu', '03/03/2017', 'Sinh học', 'Hoạt động'),
('K04', 'Khoa Tiếng Anh', 'V04', 'Phạm Thị I', '0987654324', 'khoa4@univ.edu', '04/04/2018', 'Tiếng Anh', 'Hoạt động'),
('K05', 'Khoa Môi trường', 'V05', 'Hoàng Văn J', '0987654325', 'khoa5@univ.edu', '05/05/2019', 'Môi trường', 'Hoạt động');

-- Thêm dữ liệu mẫu cho tblNganh
INSERT INTO tblNganh (MaNganh, TenNganh, MaKhoa, MoTaNganh, TrangThaiNganh) VALUES
('N01', 'Công nghệ phần mềm', 'K01', 'Phần mềm', 'Hoạt động'),
('N02', 'Kinh tế quốc tế', 'K02', 'Kinh tế', 'Hoạt động'),
('N03', 'Sinh học phân tử', 'K03', 'Sinh học', 'Hoạt động'),
('N04', 'Ngôn ngữ Anh', 'K04', 'Tiếng Anh', 'Hoạt động'),
('N05', 'Quản lý môi trường', 'K05', 'Môi trường', 'Hoạt động');

-- Thêm dữ liệu mẫu cho tblLop
INSERT INTO tblLop (MaLop, KhoaHoc, TenLop, MaNganh) VALUES
('L01', 2019, '19CNTT1', 'N01'),
('L02', 2019, '19KT1', 'N02'),
('L03', 2019, '19SH1', 'N03'),
('L04', 2019, '19TA1', 'N04'),
('L05', 2019, '19MT1', 'N05');

-- Thêm dữ liệu mẫu cho tblGiangVien
INSERT INTO tblGiangVien (MSGV, HoTenGV, NgaySinhGV, GioiTinhGV, QueQuanGV, EmailGV, MaNganh, SoDienThoaiGV, AnhGV, TrangThaiGV) VALUES
('10000001', 'Nguyễn Văn Giáo', '01/01/1980', 'Nam', 'Hà Nội', 'gv1@univ.edu', 'N01', '0901111111', '', 'Hoạt động'),
('10000002', 'Trần Thị Giáo', '02/02/1981', 'Nữ', 'Hải Phòng', 'gv2@univ.edu', 'N02', '0902222222', '', 'Hoạt động'),
('10000003', 'Lê Văn Giáo', '03/03/1982', 'Nam', 'Nam Định', 'gv3@univ.edu', 'N03', '0903333333', '', 'Hoạt động'),
('10000004', 'Phạm Thị Giáo', '04/04/1983', 'Nữ', 'Thái Bình', 'gv4@univ.edu', 'N04', '0904444444', '', 'Hoạt động'),
('10000005', 'Hoàng Văn Giáo', '05/05/1984', 'Nam', 'Nghệ An', 'gv5@univ.edu', 'N05', '0905555555', '', 'Hoạt động');

-- Thêm dữ liệu mẫu cho tblSinhVien
INSERT INTO tblSinhVien (MSSV, HoTenSV, NgaySinhSV, GioiTinhSV, QueQuanSV, EmailSV, MaLop, SoDienThoaiSV, AnhSV, TrangThaiSV) VALUES
('20000001', 'Nguyễn Văn Sinh', '01/01/2002', 'Nam', 'Hà Nội', 'sv1@univ.edu', 'L01', '0911111111', '', 'Hoạt động'),
('20000002', 'Trần Thị Sinh', '02/02/2002', 'Nữ', 'Hải Phòng', 'sv2@univ.edu', 'L02', '0922222222', '', 'Hoạt động'),
('20000003', 'Lê Văn Sinh', '03/03/2002', 'Nam', 'Nam Định', 'sv3@univ.edu', 'L03', '0933333333', '', 'Hoạt động'),
('20000004', 'Phạm Thị Sinh', '04/04/2002', 'Nữ', 'Thái Bình', 'sv4@univ.edu', 'L04', '0944444444', '', 'Hoạt động'),
('20000005', 'Hoàng Văn Sinh', '05/05/2002', 'Nam', 'Nghệ An', 'sv5@univ.edu', 'L05', '0955555555', '', 'Hoạt động');

-- Thêm dữ liệu mẫu cho tblHocPhan
INSERT INTO tblHocPhan (MaHocPhan, TenHocPhan, SoTinChi, HocKy, MaNganh, MoTaHocPhan) VALUES
('HP01', 'Lập trình Java', 3, 1, 'N01', 'Học phần Java'),
('HP02', 'Kinh tế vi mô', 3, 1, 'N02', 'Học phần Kinh tế'),
('HP03', 'Sinh học đại cương', 3, 1, 'N03', 'Học phần Sinh học'),
('HP04', 'Tiếng Anh cơ bản', 3, 1, 'N04', 'Học phần Tiếng Anh'),
('HP05', 'Quản lý môi trường', 3, 1, 'N05', 'Học phần Môi trường');

-- Thêm dữ liệu mẫu cho tblLopHocPhan
INSERT INTO tblLopHocPhan (MaLopHocPhan, TenLopHocPhan, MaHocPhan, MSGV, SoBuoi, SoTiet, SoTuanHoc, ThuTiet, PhongHoc, ThoiGianBatDau, ThoiGianKetThuc, ThoiGianHoc, SoLuongToiDa, TrangThaiLopHocPhan) VALUES
('LHP01', 'Lớp Java 1', 'HP01', '10000001', 15, 45, '15', '2-4-6', 'A101', '01/09/2023', '15/12/2023', '7:00-9:00', 50, 'Đang mở'),
('LHP02', 'Lớp Kinh tế 1', 'HP02', '10000002', 15, 45, '15', '3-5-7', 'B201', '02/09/2023', '16/12/2023', '9:00-11:00', 50, 'Đang mở'),
('LHP03', 'Lớp Sinh học 1', 'HP03', '10000003', 15, 45, '15', '2-4-6', 'C301', '03/09/2023', '17/12/2023', '13:00-15:00', 50, 'Đang mở'),
('LHP04', 'Lớp Tiếng Anh 1', 'HP04', '10000004', 15, 45, '15', '3-5-7', 'D401', '04/09/2023', '18/12/2023', '15:00-17:00', 50, 'Đang mở'),
('LHP05', 'Lớp Môi trường 1', 'HP05', '10000005', 15, 45, '15', '2-4-6', 'E501', '05/09/2023', '19/12/2023', '17:00-19:00', 50, 'Đang mở');

-- Thêm dữ liệu mẫu cho tblDangKyHocPhan
INSERT INTO tblDangKyHocPhan (MaDangKyHocPhan, MSSV, MaLopHocPhan, NgayDangKy, TrangThaiDangKyHocPhan) VALUES
('DKHP01', '20000001', 'LHP01', '01/09/2023', 'Đã đăng ký'),
('DKHP02', '20000002', 'LHP02', '02/09/2023', 'Đã đăng ký'),
('DKHP03', '20000003', 'LHP03', '03/09/2023', 'Đã đăng ký'),
('DKHP04', '20000004', 'LHP04', '04/09/2023', 'Đã đăng ký'),
('DKHP05', '20000005', 'LHP05', '05/09/2023', 'Đã đăng ký');

-- Thêm dữ liệu mẫu cho tblDiemLopHocPhan
INSERT INTO tblDiemLopHocPhan (MaDiemLopHocPhan, MaDangKyHocPhan, DiemQuaTrinh, DiemThi, DiemTongKet, XepLoai) VALUES
('DLP01', 1, 8.0, 7.5, 7.8, 'Giỏi'),
('DLP02', 2, 7.0, 6.5, 6.8, 'Khá'),
('DLP03', 3, 9.0, 8.5, 8.8, 'Giỏi'),
('DLP04', 4, 6.0, 5.5, 5.8, 'Trung bình'),
('DLP05', 5, 5.0, 4.5, 4.8, 'Yếu');

-- Thêm dữ liệu mẫu cho tblDiemDanh
INSERT INTO tblDiemDanh (MaDiemDanh, MaDangKyHocPhan, ChuoiDiemDanh, GhiChu) VALUES
('DD01', 1, '11011', 'Đủ'),
('DD02', 2, '11101', 'Đủ'),
('DD03', 3, '10111', 'Đủ'),
('DD04', 4, '11110', 'Thiếu 1 buổi'),
('DD05', 5, '11111', 'Đủ');

-- Thêm dữ liệu mẫu cho tblTaiKhoan
INSERT INTO tblTaiKhoan (MaNguoiDung, MatKhau, ChucVu, TrangThaiTaiKhoan) VALUES
('20000001', '1', 'sinhvien', 'Hoạt động'),
('10000001', '1', 'giangvien', 'Hoạt động'),
('00000001', '1', 'admin', 'Hoạt động'),
('20000002', '1', 'sinhvien', 'Hoạt động'),
('10000002', '1', 'giangvien', 'Hoạt động');