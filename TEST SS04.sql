CREATE DATABASE ShopManager;

USE ShopManager;

CREATE TABLE Categories (
    category_id int primary key,
    category_name nvarchar(255)
);

CREATE TABLE Products (
     product_id int primary key,
     product_name nvarchar(255),
     price decimal(18,2),
     stock int,
     category_id int,
     foreign key (category_id) references Categories(category_id)
     );
     
INSERT IGNORE INTO Categories (category_id, category_name) values 
(1, 'Điện tử'), (2, 'Thời trang');

INSERT INTO Products (product_id, product_name, price, stock, category_id) values
(1, 'iPhone 15', 25000000, 10, 1),
(2, 'SAMSUNG S23', 20000000, 5, 1),
(3, 'Áo sơ mi nam', 500000, 50, 2),
(4, 'Giày thể thao', 1200000, 20, 2);

UPDATE Products 
SET price = 26000000 
WHERE product_name = N'iPhone 15';

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE from Products 
WHERE  product_id = 4;

DELETE from Products 
WHERE price < 1000000;

SELECT * FROM Products;

SELECT * FROM Products 
where stock > 15;


SELECT * FROM Products 
WHERE stock > 1000000 & stock < 25000000









     
