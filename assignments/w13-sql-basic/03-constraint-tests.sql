INSERT INTO products (product_id, product_code, product_name, category, unit_price)
VALUES (1, 'P008', 'Sản phẩm mới T1', 'Điện tử', 150000);
ERROR:  relation "products" does not exist
LINE 1: INSERT INTO products (product_id, product_code, product_name...
                    ^ 
SQL state: 42P01
Character: 13

INSERT INTO products (product_id, product_code, product_name, category, unit_price)
VALUES (8, 'P001', 'Sản phẩm mới T2', 'Gia dụng', 220000);
ERROR:  relation "products" does not exist
LINE 1: INSERT INTO products (product_id, product_code, product_name...
                    ^ 
SQL state: 42P01
Character: 13

INSERT INTO products (product_id, product_code, product_name, category, unit_price)
VALUES (9, 'P009', NULL, 'Thời trang', 180000);
ERROR:  relation "products" does not exist
LINE 2: INSERT INTO products (product_id, product_code, product_name...
                    ^ 
SQL state: 42P01
Character: 15

INSERT INTO products (product_id, product_code, product_name, category, unit_price)
VALUES (10, 'P010', 'Sản phẩm thử nghiệm T4', 'Thực phẩm', -50000);
ERROR:  relation "products" does not exist
LINE 1: INSERT INTO products (product_id, product_code, product_name...
                    ^ 
SQL state: 42P01
Character: 13

SELECT COUNT(*) AS total_rows FROM public.hw13_products;