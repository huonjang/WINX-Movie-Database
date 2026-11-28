# Module Giang – Tài khoản và thành viên

Phụ trách 6 bảng: `USER`, `MEMBER`, `ADMIN`, `MEMBER_FOLLOW`, `MEMBER_GENRE`, `RECOMMENDATION_PROFILE`; ràng buộc liên quan RB13 và phần trọng số RB18; function `fn_MemberGenreAffinity`.

## Các SQL cần copy từ MySQL Workbench vào thư mục này

- `01_Giang_Core_DDL.sql` – 5 bảng lõi.
- `02_Giang_MemberGenre_DDL.sql` – bảng thứ 6, yêu cầu Hân tạo `GENRE` trước.
- `03_Giang_Account_Triggers.sql` – ràng buộc tài khoản lớp cha/con.
- `03b_Giang_Register_Procedures_OPTIONAL.sql` – thủ tục đăng ký hỗ trợ.
- `04_Giang_Sample_Data.sql` – dữ liệu mẫu, yêu cầu có đủ `GENRE`.
- `05_Giang_Function.sql` – `fn_MemberGenreAffinity`, đợi `TITLE_RATING` và `TITLE_GENRE`.
- `06_Giang_Tests.sql` – script kiểm thử, tách các test cần phụ thuộc thành các phần dễ chạy.
- `07_Giang_Integration_Check.sql` – kiểm tra khi đã ghép toàn bộ 32 bảng.

`00_Database.sql` thuộc phần khởi tạo chung; nên để tại `database/integration/` sau khi nhóm chốt.

## Tiến độ (qua ảnh Workbench được cung cấp)

- Đã tạo 6 bảng, mỗi bảng tối thiểu 5 dòng mẫu; `USER` có 10 dòng.
- 4 test cố tình vi phạm trả lỗi kỳ vọng: không tự follow; hai trọng số tổng sai; preference_level=6; ADMIN tạo MEMBER.
- **Chưa xác nhận:** chạy function trên schema tích hợp, dữ liệu ratings, kiểm thử cuối cùng và tích hợp tất cả module.

> Không commit bản `GENRE` tạm để demo nếu có xung đột với DDL của Hân.
