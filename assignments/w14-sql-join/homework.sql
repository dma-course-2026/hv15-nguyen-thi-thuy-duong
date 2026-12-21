-- ---------------------------------------------------------------------
-- PHẦN 1: KIỂM TRA DỮ LIỆU SETUP TỪ BÀI 01
-- ---------------------------------------------------------------------

SELECT COUNT(*) AS total_categories FROM public.product_categories;
SELECT COUNT(*) AS total_products FROM public.dml_products;
-- =====================================================================
-- 2. Core — Tạo bảng và nạp dữ liệu
-- =====================================================================
-- Bước 2: Tạo bảng public.stock_receipts
CREATE TABLE public.stock_receipts (
       receipt_id INTEGER PRIMARY KEY,
	   product_id INTEGER NOT NULL REFERENCES public.dml_products(product_id),
	   received_on DATE NOT NULL,
	   quantity   INTEGER NOT NULL CHECK (quantity > 0)
);
-- Bước 3: Nạp 5 dòng dữ liệu mẫu
INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES 
    (101, 1, '2026-01-05', 6),
    (102, 1, '2026-01-08', 4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08', 8),
    (105, 4, '2026-01-09', 2);
	
-- Bước 4: Kiểm tra lại dữ liệu
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY receipt_id;
-- =====================================================================
-- 3. Core — Sửa, xóa và đọc lại
-- =====================================================================
-- 1. Sửa số lượng lần nhập mã 102 từ 4 thành 5
-- Xem đúng dòng trước khi UPDATE
SELECT * FROM public.stock_receipts
WHERE receipt_id = 102;
-- Cập nhật số lượng thành 5
UPDATE public.stock_receipts
SET quantity =5
WHERE receipt_id = 102
-- 2. Xóa lần nhập mã 105 bị ghi nhầm
-- Xem đúng dòng trước khi DELETE
SELECT * FROM public.stock_receipts
WHERE receipt_id = 105;
-- Xóa dòng mã 105
DELETE FROM public.stock_receipts
WHERE receipt_id = 105
-- Kiểm tra mã 105 không còn (kết quả trả về 0 dòng)
SELECT * FROM public.stock_receipts
WHERE receipt_id = 105;
-- Kiểm tra tổng số dòng còn lại (kết quả mong đợi: 4)
SELECT COUNT(*) AS total_receipts
FROM public.stock_receipts;
-- 3. Lấy 2 lần nhập gần nhất (cùng ngày thì receipt_id lớn hơn đứng trước)
-- Kết quả mong đợi theo thứ tự: 104, 102
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;

-- =====================================================================
-- 4. Core — Trả lời bằng JOIN
-- =====================================================================
-- Q1 — Xem lịch sử nhập hàng
-- Mốc tự kiểm tra: 4 dòng. Áo xuất hiện hai lần với hai mã lần nhập khác nhau.
SELECT r.receipt_id, r.received_on, r.quantity, p.product_name, c.category_description
FROM public.stock_receipts AS r
INNER JOIN public.dml_products AS p
     ON r.product_id =p.product_id
INNER JOIN public.product_categories AS c
     ON p.category_id= c.category_id
ORDER BY r.receipt_id ASC;

-- Q2 — Xem tất cả sản phẩm
-- Mốc tự kiểm tra: 6 dòng (4 lần nhập và 2 dòng có receipt_id là NULL).
SELECT
    p.product_id,
    p.product_name,
    r.receipt_id,
    r.received_on
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
ORDER BY p.product_id ASC, r.receipt_id ASC;

-- Q3 — Tìm sản phẩm chưa có lần nhập
-- Mốc tự kiểm tra: Túi và Mũ.
SELECT
    p.product_id,
    p.product_name
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
WHERE r.receipt_id IS NULL
ORDER BY p.product_id ASC;