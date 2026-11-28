# WINX Movie Database

**Database Systems – Assignment 2 | HCMUT | Team WINX**

Hệ thống quản lý và đánh giá phim tích hợp gợi ý cá nhân hóa, tiếp nối thiết kế EERD và lược đồ quan hệ của Assignment 1.

> **Trạng thái:** Đang phát triển. Repository này là nơi tích hợp code của cả nhóm, **chưa** phải bản triển khai hoàn chỉnh. Các thư mục SQL module đang chờ thành viên đưa file đã kiểm thử lên.

## Công nghệ và phạm vi

- **DBMS:** MySQL 8.0.16+ (ưu tiên MySQL 8.4 LTS), InnoDB, utf8mb4.
- **Cơ sở dữ liệu:** `winx_btl2` (tên thống nhất cho môi trường demo).
- **Thiết kế:** 32 bảng, 5 module, 19 nhóm ràng buộc nghiệp vụ RB01–RB19.
- **Ứng dụng:** Stack frontend/backend sẽ được bổ sung sau khi nhóm chốt.
- **Nguồn chuẩn:** `docs/requirements/WINX_Schema_MySQL_v1.docx`. Khi thay đổi tên bảng/cột/kiểu dữ liệu phải cập nhật tài liệu và thông báo các module liên quan.

## Thành viên và module

| Thành viên | Module phụ trách | Thư mục |
|---|---|---|
| Trần Thị Hương Giang | Tài khoản, thành viên, tích hợp database, `fn_MemberGenreAffinity` | `database/modules/giang/` |
| Nguyễn Ngọc Hân | Phim, mùa/tập, thể loại | `database/modules/han/` |
| Lưu Kim Tuyền | Chấm điểm, review, reply và tương tác | `database/modules/tuyen/` |
| Lê Nguyễn Tường Vi | Nhân sự, sản xuất và kiểm duyệt | `database/modules/vi/` |
| Trần Văn Phương | Danh sách cá nhân, tương đồng và gợi ý | `database/modules/phuong/` |

## Cấu trúc thư mục

```text
WINX-Movie-Database/
├── README.md
├── .gitignore
├── CONTRIBUTING.md
├── docs/
│   ├── assignment-1/           # Báo cáo BTL1 đã hoàn thành
│   └── requirements/           # Đề bài và schema thống nhất
├── database/
│   ├── RUN_ORDER.md            # Thứ tự chạy, phụ thuộc FK và dữ liệu
│   ├── modules/
│   │   ├── giang/
│   │   ├── han/
│   │   ├── tuyen/
│   │   ├── vi/
│   │   └── phuong/
│   └── integration/            # Script tích hợp khi đủ 5 module
├── application/                # Ứng dụng kết nối MySQL (sắp tích hợp)
├── tests/                      # Test liên module
└── report/                     # Báo cáo, ảnh minh chứng
```

## Bắt đầu với MySQL Workbench

1. Cài MySQL Server và MySQL Workbench. Kết nối vào MySQL bằng tài khoản có quyền tạo schema, bảng, routine và trigger.
2. Đọc `database/RUN_ORDER.md`. **Không** bấm chạy tất cả SQL một cách ngẫu nhiên: module có phụ thuộc khóa ngoại.
3. Với module của Giang, đặt các file SQL hiện có vào `database/modules/giang/`; chạy `00_Database.sql` (để ở `database/integration/` khi thống nhất), `01_Giang_Core_DDL.sql`, `03_Giang_Account_Triggers.sql`. File `03b_Giang_Register_Procedures_OPTIONAL.sql` là thủ tục hỗ trợ tùy chọn.
4. Chỉ chạy `02_Giang_MemberGenre_DDL.sql` sau khi bảng `GENRE` của Hân đã có; chỉ chạy `04_Giang_Sample_Data.sql` khi đã có dữ liệu `GENRE` thích hợp.
5. Chỉ chạy `05_Giang_Function.sql` khi `TITLE_RATING` của Tuyền và `TITLE_GENRE` của Phương đã được tạo. Kiểm thử function với dữ liệu rating thực tế.
6. Chạy test độc lập trước; sau khi đủ các module mới chạy bộ tích hợp trên **một database trống**.

Kiểm tra nhanh:

```sql
USE winx_btl2;
SELECT COUNT(*) AS table_count
FROM information_schema.tables
WHERE table_schema = 'winx_btl2' AND table_type = 'BASE TABLE';
```

**Kết quả cuối kỳ kỳ vọng:** 32 bảng; mỗi bảng có ít nhất 5 dòng có ý nghĩa; kiểm tra khóa/ràng buộc RB01–RB19; kiểm thử thủ tục, trigger, function và ứng dụng kết nối MySQL. Đề BTL2 yêu cầu **mỗi thành viên đóng góp ít nhất một mục thuộc Phần 2**.

## Tiến độ kiểm thử hiện biết

- Giang: 6 bảng đã tạo và nạp dữ liệu mẫu; kết quả đếm `USER=10`, 5 bảng còn lại mỗi bảng `=5`.
- Giang: 4 kiểm thử âm tính đã được MySQL từ chối như dự kiến (RB13, tổng trọng số RB18, mức yêu thích 1–5, lớp con MEMBER/ADMIN).
- `fn_MemberGenreAffinity`: **chưa xác nhận chạy thành công**; cần các bảng rating/genre liên quan.
- Tổng hợp 32 bảng, 19 nhóm RB và giao diện: **chưa xác nhận**.

## Quy trình cộng tác

- Mỗi người tạo branch `feature/<ten>-<noi-dung>`, ví dụ `feature/giang-account-module`.
- Chỉ commit mã nguồn và dữ liệu demo không nhạy cảm. **Không commit** `.env`, mật khẩu, kết nối thật, dump CSDL cá nhân.
- Push branch lên GitHub, tạo Pull Request vào `main`, đính kèm mô tả và ảnh/log test.
- Không sửa trực tiếp module của người khác nếu chưa thống nhất; Giang hỗ trợ kiểm tra thứ tự triển khai và tích hợp.
- Không chạy file seed lặp lại trên DB đã có dữ liệu nếu script không idempotent.

Xem chi tiết: [CONTRIBUTING.md](CONTRIBUTING.md), [RUN_ORDER.md](database/RUN_ORDER.md).

## Tài liệu tham khảo nội bộ

- `docs/assignment-1/WINX_Assignment1_Report.pdf` – báo cáo Assignment 1.
- `docs/requirements/Assignment2_Description.docx` – yêu cầu bài tập lớn 2.
- `docs/requirements/WINX_Schema_MySQL_v1.docx` – schema MySQL đã thống nhất, nguồn tham chiếu khi viết DDL.
