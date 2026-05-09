CREATE DATABASE ss02_tsu;
USE ss02_tsu;
CREATE TABLE products(
	MaSP INT PRIMARY KEY,
    TenSP VARCHAR(150) NOT NULL,
    GiaBan DECIMAL(10, 2) NOT NULL CHECK (GiaBan >= 0), -- 10 là tổng chữ số, số 2 là số sau dấu phấy 99999999,23
    SoLuongTonKHo INT DEFAULT 1
);