CREATE DATABASE Customer_Point;
CREATE SCHEMA CP;
CREATE TABLE CP.Customer (
     id      SERIAL        PRIMARY KEY,
     name    VARCHAR(100),
     email   VARCHAR(100),
     phone   VARCHAR(20),
     points  INT
);

CREATE TABLE CP.Orders (
    id             SERIAL          PRIMARY KEY,
    customer_id    INT,
    order_date     DATE,
    total_amount   NUMERIC(10,2)
);

--- 1. Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO CP.Customer (name, email, phone, points)
VALUES  ('Vũ Thị Hoa',       'hoa.vu@gmail.com',      '0901234567', 430),
        ('Đặng Văn Hùng',    'hung.dang@gmail.com',   '0923456789', 175),
        ('Bùi Thị Mai',      'mai.bui@yahoo.com',     '0945678901', 290),
        ('Nguyễn Văn Dũng',  'dung.nv@gmail.com',     '0956789012', 610),
        ('Trần Minh Khoa',   'khoa.tran@gmail.com',   '0967890123', 55),
        ('Lê Thị Thu',       'thu.le@outlook.com',    '0978901234', 380),
        ('Phạm Quang Vinh',  NUll,                    '0989012345', 120);

INSERT INTO CP.Orders (id, customer_id, order_date, total_amount)
VALUES      (1,  1, '2024-01-05',  1500000.00),
            (2,  2, '2024-01-12',  3200000.00),
            (3,  1, '2024-02-08',   850000.00),
            (4,  3, '2024-02-20',  5000000.00),
            (5,  2, '2024-03-15',  2100000.00),
            (6,  4, '2024-03-28',   670000.00),
            (7,  3, '2024-04-10',  4300000.00);

---1. Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) -
-- Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
SELECT
        SUM(o.total_amount) "total_revenue",
        COUNT(o.id) "total_orders",
        AVG(o.total_amount) "average_value"
FROM    CP.Orders o;

---2. Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
SELECT    extract(YEAR FROM o.order_date) as "Năm",
          SUM(o.total_amount)
FROM CP.Orders o
GROUP BY extract(YEAR FROM o.order_date)
ORDER BY "Năm";

---3. Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
SELECT    extract(YEAR FROM o.order_date) as "Năm",
          SUM(o.total_amount)
FROM CP.Orders o
GROUP BY extract(YEAR FROM o.order_date)
HAVING sum(o.total_amount) > 50000000
ORDER BY "Năm";


---4. Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
SELECT  id, customer_id, order_date, total_amount
FROM CP.Orders
ORDER BY  total_amount DESC
LIMIT 5;
