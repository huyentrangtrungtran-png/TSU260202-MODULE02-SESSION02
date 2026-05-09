CREATE DATABASE ss02_tsu;
USE ss02_tsu;
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password VARCHAR(255) NOT NULL,
    status VARCHAR(10) DEFAULT 'ACTIVE',-- Nếu không nhập trạng thái thì mặc định là 'ACTIVE'
    CONSTRAINT chk_status CHECK (status IN ('ACTIVE', 'INACTIVE')) 
);