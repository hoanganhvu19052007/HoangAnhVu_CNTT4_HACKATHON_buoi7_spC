CREATE DATABASE botrobuoi7;

USE botrobuoi7;

CREATE TABLE Users (
	user_id VARCHAR(5) PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(100) NOT NULL UNIQUE,
    user_phone  VARCHAR(15) UNIQUE
 );
 
 CREATE TABLE Products (
	product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    product_price DECIMAL(10, 2) NOT NULL,
    stock_quantity  INT NOT NULL
 );
 
  CREATE TABLE Orders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    order_date DATE NOT NULL,
    total_price  DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
 );

  CREATE TABLE Order_Details (
	order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
    ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
 );

INSERT INTO Users (user_id, user_name, user_email, user_phone) 
VALUES
('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', '0923456789'),
('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', '0934567890'),
('U004', 'Phạm Thu Hà', 'ha.pham@gmail.com', '0945678901'),
('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', '0956789012');

INSERT INTO Products (product_id, product_name, product_price, stock_quantity) 
VALUES
('P001', 'Áo thun nam', 199000, 50),
('P002', 'Quần jean nữ', 399000, 40),
('P003', 'Giày sneaker', 899000, 30),
('P004', 'Túi xách thời trang', 599000, 20),
('P005', 'Đồng hồ đeo tay', 1299000, 15);

INSERT INTO Orders (order_id, user_id, order_date, total_price, order_status) VALUES
(1, 'U001', '2025-03-01', 398000, 'Completed'),
(2, 'U002', '2025-03-02', 899000, 'Completed'),
(3, 'U003', '2025-03-03', 399000, 'Processing'),
(4, 'U001', '2025-03-04', 2598000, 'Cancelled'),
(5, 'U004', '2025-03-05', 1797000, 'Pending');

INSERT INTO Order_Details (order_detail_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 'P001', 2, 199000),
(2, 2, 'P003', 1, 899000),
(3, 3, 'P002', 1, 399000),
(4, 4, 'P005', 2, 1299000),
(5, 5, 'P004', 3, 599000);

-- 3. Cập nhật thông tin người dùng
UPDATE Users
SET user_phone = '096532628'
WHERE user_id = 'U003';
-- 4. Cập nhật đơn hàng đã hủy
UPDATE Orders
SET order_status = 'Cancelled'
WHERE order_id = 3;
-- 5. xóa tất cả các bản ghi trong bảng Orders có order_status là "Cancelled" và order_date trước ngày "2025-03-04".
DELETE FROM Orders
WHERE order_status = 'Cancelled' AND order_date < '2025-03-04';

-- 6.  Liệt kê danh sách các đơn hàng gồm các cột: order_id, order_date, order_status có trạng thái là 'Completed' và ngày đặt hàng sau ngày “2025-03-01”.
SELECT order_id, order_date, order_status FROM Orders
WHERE  order_status = 'Completed' AND order_date > '2025-03-01';

-- 7. Lấy thông tin user_name, user_phone, user_email, của những người dùng có số điện thoại bắt đầu bằng “09”.
SELECT user_name, user_phone, user_email FROM Users
WHERE user_phone LIKE '09%';

-- 8. Hiển thị danh sách tất cả các đơn hàng gồm: order_id, user_id, order_date. Kết quả sắp xếp theo (order_date) giảm dần.
SELECT order_id, user_id, order_date FROM Orders
ORDER BY order_date DESC;

-- 9.  Lấy 3 bản ghi đầu tiên trong bảng Orders có order_status là 'Completed'.
SELECT * FROM Orders 
WHERE order_status = 'Completed'
LIMIT 3;

-- 10. Hiển thị thông tin gồm mã người dùng (user_id) và tên người dùng (user_name)
-- từ bảng User, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).

SELECT user_id, user_name FROM Users
LIMIT 3 OFFSET 2;

-- 11. Hiển thị danh sách đơn hàng gồm: order_id, user_name (từ bảng Users), order_date và total_price. Chỉ lấy những đơn hàng có order_status = 'Completed'.
SELECT 
	Orders.order_id,
    Users.user_name,
    Orders.order_date,
    Orders.total_price
FROM Orders 
INNER JOIN Users ON Orders.user_id = Users.user_id
WHERE Orders.order_status = 'Completed';

-- 12.Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng (nếu có). Kết quả phải bao gồm cả những sản phẩm chưa từng được bán.
SELECT 
	Products.product_id,
    Products.product_name,
    Order_Details.order_id
FROM Products
LEFT JOIN Order_Details ON Products.product_id = Order_Details.product_id;

-- 13. Tính tổng số đơn hàng theo từng (order_status). Kết quả hiển thị 2 cột: order_status và Total_Order
SELECT order_status, COUNT(*) AS Total_order FROM Orders 
GROUP BY order_status;
-- 14. Thống kê số lượng đơn hàng của mỗi người dùng. Hiển thị user_id và Count_Order. Chỉ hiện những người dùng có từ 2 đơn hàng trở lên.
SELECT user_id, COUNT(order_id) AS Count_Order FROM Orders
GROUP BY user_id
HAVING COUNT(order_id) >= 2;

-- 15. Lấy thông tin các đơn hàng gồm: (order_id, order_date, total_price) có total_price lớn hơn giá trị trung bình của tất cả các đơn hàng trong bảng Orders.
SELECT order_id, order_date, total_price FROM Orders 
WHERE total_price > (
		SELECT AVG(total_price) FROM Orders
	);
    
