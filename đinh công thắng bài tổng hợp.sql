-- Task 1: Tạo cơ sở dữ liệu
CREATE DATABASE IF NOT EXISTS QuanLyNhanSu;
USE QuanLyNhanSu;

-- Task 2: Tạo bảng PhongBan
CREATE TABLE PhongBan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_phong_ban VARCHAR(100) NOT NULL
);

-- Task 3: Tạo bảng NhanVien
CREATE TABLE NhanVien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    ngay_vao_lam DATE,
    phong_ban_id INT,
    CONSTRAINT fk_phong_ban FOREIGN KEY (phong_ban_id)
        REFERENCES PhongBan(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Task 4: Chèn dữ liệu vào bảng PhongBan
INSERT INTO PhongBan (ten_phong_ban) VALUES
('Nhân sự'),
('Kế toán'),
('IT');

-- Task 5: Chèn dữ liệu vào bảng NhanVien
INSERT INTO NhanVien (ho_ten, email, ngay_vao_lam, phong_ban_id) VALUES
('Nguyễn Văn A', 'a.nv@email.com', '2023-10-01', 1),
('Trần Thị B', 'b.tt@email.com', '2023-11-01', 2);

-- Task 6: Chèn dữ liệu từ CSV (sử dụng mysqlimport)
-- Lệnh này sẽ được ghi trong báo cáo, không phải trong SQL script
-- mysqlimport --local --fields-terminated-by=',' --ignore-lines=1 -u root -p QuanLyNhanSu NhanVien.csv

-- Task 7: Truy vấn dữ liệu nhân viên thuộc phòng IT
SELECT nv.* 
FROM NhanVien nv
JOIN PhongBan pb ON nv.phong_ban_id = pb.id
WHERE pb.ten_phong_ban = 'IT';

-- Task 8: Cập nhật phòng ban của nhân viên "Trần Văn An" sang 'Nhân sự'
UPDATE NhanVien nv
JOIN PhongBan pb ON pb.ten_phong_ban = 'Nhân sự'
SET nv.phong_ban_id = pb.id
WHERE nv.ho_ten = 'Trần Văn An';

-- Task 9: Xóa nhân viên "Lê Thị Bích"
DELETE FROM NhanVien
WHERE ho_ten = 'Lê Thị Bích';
