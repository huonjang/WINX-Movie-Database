# Tích hợp toàn bộ database

Thư mục dành cho các script dùng chung sau khi nhóm đã review module, ví dụ:

- `00_Database.sql` – tạo schema (Giang đã có ở máy).
- `full_schema.sql` – DDL đầy đủ theo thứ tự FK, **chỉ tạo khi thật sự ghép xong**.
- `full_seed.sql` – dữ liệu mẫu >=5 hàng/bảng, theo thứ tự cha → con.
- `full_verify.sql` – kiểm tra 32 bảng, RB01–RB19 và các routine.

Hiện chưa có file `full_*.sql` vì thiếu các module của thành viên khác. Không tự tạo file trống mang tên script chạy được.
