# Bài tập w14-sql-join

## 1. Chuẩn bị 2 bảng từ Bài 01
- Dùng lại 2 bảng có sẵn từ Bài 01 là `public.product_categories` (3 dòng) và `public.dml_products` (5 dòng), nối với nhau qua `category_id`.
- Chạy `SELECT COUNT(*)` để kiểm tra lại số dòng, không chạy lại script reset.
- Tạo thêm bảng `public.stock_receipts` có khóa ngoại `product_id` trỏ về `public.dml_products(product_id)` rồi nạp 5 dòng dữ liệu. Chỉ sửa/xóa trên bảng này.

## 2. Kết quả Q1 - Q3
- Q1: 4 dòng (gồm các mã 101, 102, 103, 104 sau khi đã sửa số lượng mã 102 thành 5 và xóa mã 105). Áo xuất hiện 2 lần.
- Q2: 6 dòng (4 dòng có lần nhập và 2 dòng chưa có lần nhập nên `receipt_id`, `received_on` là NULL).
- Q3: 2 dòng, là sản phẩm Túi (id 2) và Mũ (id 5).

## 3. Tại sao Áo xuất hiện 2 lần ở Q1?
- Đây không phải lỗi trùng dữ liệu.
- Một sản phẩm có thể nhập kho nhiều lần
- Trong bảng `stock_receipts`, sản phẩm Áo (product_id = 1) có 2 lần nhập riêng biệt là phiếu 101 (ngày 2026-01-05, số lượng 6) và phiếu 102 (ngày 2026-01-08, số lượng 5). Khi JOIN theo `product_id` thì sẽ ra 2 dòng tương ứng với 2 phiếu đó.