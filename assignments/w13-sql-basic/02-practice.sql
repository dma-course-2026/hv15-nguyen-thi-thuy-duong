SET ROLE dma;

SELECT *
FROM public.hw13_products order by product_id ASC;

SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products WHERE unit_price>=80000 AND stock_quantity > 0 order by product_id ASC;

SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products WHERE unit_price BETWEEN 10000 AND 100000
ORDER BY unit_price DESC, product_id ASC
LIMIT 3;

SELECT product_id, product_name, note
FROM public.hw13_products WHERE note IS NULL order by product_id ASC;

SELECT product_id, product_name, unit_price, stock_quantity, (unit_price * stock_quantity) AS inventory_value
FROM public.hw13_products order by product_id ASC

SELECT product_id, product_name, category, stock_quantity
FROM public.hw13_products WHERE (category='Văn phòng phẩm' or category='Gia dụng') AND stock_quantity >0 order by product_id ASC; 