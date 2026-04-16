USE session03_sql;

-- 1. Cầu trúc bảng đơn hàng hiện tại 
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
-- Giải pháp Soft Delete thường yêu cầu thêm cột này:
IsDeleted BIT DEFAULT 0

);

-- 2. Dữ liệu thực tế: Hồn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES
	(N'Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
	(N'Khách hàng vang lai', '2023-02-15', 1200000, 'Canceled' ), -- "Rac" can xử lý
	(N'Trần Thị B', '2023-05-20', 300000, 'Canceled' ),				-- "Rác" cân xử lý
	(N'Lê Văn C', '2024-01-05', 850000, 'Completed' );

-- 3. Vẫn đề truy vẫn chậm:
-- Môi khi tìm đơn hàng "Sống", hệ thong van phải quét qua đồng đơn "Hủy"
SELECT * FROM ORDERS WHERE Status = 'Completed';


