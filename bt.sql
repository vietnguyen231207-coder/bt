create database qtkd2;
use qtkd2;
CREATE TABLE categories (
    catalog_id INT PRIMARY KEY AUTO_INCREMENT,
    catalog_name VARCHAR(150) NOT NULL UNIQUE,
    catalog_descriptions TEXT,
    catalog_status BIT DEFAULT 1
);
create table product (
	product_id char(5) primary key,
    product_name varchar(200) not null unique,
    product_price float not null check(product_price>0),
    product_title text,
    catalog_id int,
    foreign key(catalog_id) references categories(catalog_id),
    catalog_status bit default(1)
    );
    insert into categories (catalog_name, catalog_descriptions)
    values
    ('điện thoại','các loại smartphone'),
    ('laptop', 'máy tính xách tay'),
    ('phụ kiện', 'phụ kiện công nghệ'),
    ('gia dụng', 'dồ điện gia dụng'),
    ('thời trang', 'quần áo & phụ kiện thời trang'),
    ('sách', 'sách giáo khoa, truyện, tiểu thuyết');
    insert into product (product_id, product_name, product_price, product_title, catalog_id)
    values
    ('P001', 'sản phẩm A', 1500, 'mô tả A', 1),
    ('P002', 'sản phẩm B', 5000, 'mô tả B', 2),
    ('P003', 'sản phẩm C', 12000, 'mô tả C', 3),
    ('P004', 'sản phẩm D', 25000, 'mô tả D', 1),
    ('P005', 'sản phẩm E', 800, 'mô tả E', 5),
    ('P006', 'sản phẩm F', 30000, 'mô tả F', 4),
    ('P007', 'sản phẩm G', 110000, 'mô tả G', 3),
    ('P008', 'sản phẩm H', 1800, 'mô tả H', 5),
    ('P009', 'sản phẩm I', 9000, 'mô tả I', 2),
    ('P010', 'sản phẩm J', 65000, 'mô tả J', 6);
UPDATE product
SET product_price = 2000
WHERE product_price < 2000;
DELETE FROM product
WHERE catalog_id = 5;
SELECT *
FROM product
WHERE product_price BETWEEN 10000 AND 100000;
SELECT *
FROM product
WHERE catalog_id IN (1, 3, 5);
SELECT *
FROM product
WHERE product_name LIKE 'Sản%';
SELECT 
    MAX(product_price) AS Gia_Max,
    MIN(product_price) AS Gia_Min,
    AVG(product_price) AS Gia_TrungBinh
FROM product;    
SELECT COUNT(*) AS SoLuongSanPham
    
    
     