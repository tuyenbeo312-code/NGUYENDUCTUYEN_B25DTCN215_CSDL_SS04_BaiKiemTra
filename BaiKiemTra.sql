create database ShopManager;
use ShopManager;

-- Tạo bảng Categories
create table Categories (
	category_id int primary key,
    category_name varchar(50) 
);

-- Tạo bảng Products 
create table Products (
	product_id int primary key,
    product_name varchar(50) not null,
    price decimal(10,2) not null,
    stock int not null,
	category_id int,
    FOREIGN KEY (category_id) references Categories(category_id)
);

-- Thêm 
INSERT INTO Categories (category_id, category_name)
values (1, "Điện tử"),
	(2, "Thời trang");
    
INSERT INTO Products (product_id, product_name, price, stock, category_id)
values (1, "iPhone 15", "25000000", 10, 1),
	(2, "Samsung S23", "20000000 ", 5, 1),
    (3, "Áo sơ mi nam", "500000  ", 50, 2),
    (4, "Giày thể thao", "1200000  ", 20, 2);
    
-- Cập nhật
-- Cập nhật giá của sản phẩm "iPhone 15" lên thành 26,000,000
Update Products
set price = 26000000
WHERE product_name = "iPhone 15";

-- Tăng số lượng tồn kho (stock) thêm 10 đơn vị cho tất cả các sản phẩm thuộc danh mục "Điện tử"
Update Products
set stock = stock + 10
WHERE category_id = 1;

-- Xóa
-- Xóa sản phẩm có product_id = 4
Delete From Products 
WHERE product_id = 4;

-- Xóa tất cả các sản phẩm có giá nhỏ hơn 1,000,000
Delete From Products 
WHERE price < 1000000;

-- Truy vấn
-- Lấy ra tất cả sản phẩm có trong bảng Products
Select * From Products;

-- Lấy ra danh sách sản phẩm có số lượng trong kho lớn hơn 15
Select * From Products
WHERE stock > 15;