-- code mẫu đã cho 

-- 1. Tạo bảng khách hàng với nhiều cột
create database customerList;
use customerlist;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);


-- 2. Dữ liệu mẫu (có các bẫy dữ liệu)
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),        -- Email NULL
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), -- Locked
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');  -- Sai City


-- Input: Bảng CUSTOMERS
-- Output: Chỉ cần CustomerID, FullName, Email, City để gửi email marketing

-- Lý do SELECT * là sai:
-- - Lôi toàn bộ hàng chục cột → tốn tài nguyên, chậm hệ thống
-- - Không kiểm soát được các bẫy dữ liệu (Email NULL, Status Locked)
-- - Gây nghẽn khi chạy trên bảng lớn

SELECT 
    CustomerID,
    FullName,
    Email,
    City
FROM CUSTOMERS
WHERE 
    Email IS NOT NULL
    AND Status = 'Active'
    AND City = N'Hà Nội';
