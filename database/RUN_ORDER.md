# Thứ tự chạy SQL và phụ thuộc giữa các module

> **Quan trọng:** Đây là thứ tự logic để tích hợp, không phải một script có thể chạy ngay. Các file SQL đầy đủ cần được mọi thành viên bổ sung. MySQL Workbench có thể chạy từng file theo thứ tự dưới đây.

## 1. Tạo database

- `00_Database.sql`: tạo `winx_btl2`, thống nhất charset/collation, SQL mode.

## 2. Các bảng gốc (không phụ thuộc FK ngoài module)

- Giang: `USER`.
- Hân: `TITLE`, `GENRE` (và cấu trúc thể loại/phim liên quan).
- Vi: `STUDIO`, `PERSON`.

## 3. Các bảng lớp con

- Giang: `MEMBER`, `ADMIN`.
- Hân: `FILM`, `TV_SERIES`, sau đó `SEASON`, `EPISODE`.

## 4. Các bảng quan hệ

- Giang: `MEMBER_FOLLOW`, `RECOMMENDATION_PROFILE`.
- Giang: `MEMBER_GENRE` **sau khi** `MEMBER` và `GENRE` tồn tại.
- Các module còn lại: tạo bảng quan hệ khi PK/FK đầu nguồn đã sẵn sàng (xem schema v1).
- `TITLE_GENRE` cần `TITLE` và `GENRE`.
- `TITLE_RATING` cần `MEMBER` và `TITLE`.
- Tạo các bảng có tham chiếu REVIEW/REPLY, REPORT, RECOMMENDATION sau các bảng nguồn.

## 5. Routines / triggers / dữ liệu mẫu

- Tạo trigger tài khoản của Giang sau bảng lõi; thủ tục đăng ký `03b` là hỗ trợ tùy chọn.
- Dữ liệu mẫu phải nạp theo thứ tự cha → con (đặc biệt dữ liệu GENRE trước MEMBER_GENRE, dữ liệu TITLE trước TITLE_RATING và TITLE_GENRE).
- Tạo `fn_MemberGenreAffinity` khi `MEMBER`, `GENRE`, `MEMBER_GENRE`, `TITLE_RATING`, `TITLE_GENRE` đã tồn tại; dữ liệu rating cần có để kiểm tra nhánh tính điểm.
- Những routine hoặc trigger nghiệp vụ khác của từng module thực hiện theo dependency tương ứng.

## 6. Kiểm thử chung trước khi nộp

1. Tạo một database demo trống.
2. Tạo đủ 32 bảng theo schema v1.
3. Nạp >=5 bản ghi **có nghĩa**/bảng.
4. Kiểm tra 19 nhóm ràng buộc RB01–RB19 (test hợp lệ và không hợp lệ).
5. Chạy function/procedure/trigger theo yêu cầu Phần 2, chụp evidence.
6. Chạy ứng dụng kết nối thật với MySQL và minh họa các màn hình Phần 3.
7. Ghi rõ phiên bản MySQL, script đã chạy và những chức năng chưa hoàn thiện.

**Không thực hiện** `SET FOREIGN_KEY_CHECKS=0` như một cách che lỗi thứ tự tạo bảng. **Không chạy seed nhiều lần** nếu script chưa được thiết kế idempotent.
