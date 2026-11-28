# Hướng dẫn đóng góp – Team WINX

## 1. Phân công

Mỗi thành viên duy trì code trong `database/modules/<ten>/`. Không thay đổi tên bảng/cột, kiểu dữ liệu hoặc ràng buộc đã chốt nếu chưa thảo luận và cập nhật `docs/requirements/WINX_Schema_MySQL_v1.docx`.

## 2. Quy trình Git

```bash
git clone <GITHUB_REPO_URL>
cd WINX-Movie-Database
git switch -c feature/giang-account-module
# Thêm code và test vào thư mục phù hợp
git add database/modules/giang/
git commit -m "feat(database): add Giang account module"
git push -u origin feature/giang-account-module
```

Sau đó tạo **Pull Request** vào `main`. Tối thiểu một thành viên khác xem qua trước khi merge. Không `git push --force` lên `main`.

## 3. Checklist khi tạo Pull Request

- [ ] Script chạy được trên database trống, có ghi rõ phiên bản MySQL.
- [ ] Các bảng có đủ PK, FK, UNIQUE, CHECK (trigger chỉ khi CHECK không thể làm được).
- [ ] Ít nhất 5 dòng dữ liệu mẫu **có ý nghĩa** cho mỗi bảng thuộc module.
- [ ] Có test thành công và test vi phạm ràng buộc, với kết quả mong đợi.
- [ ] Các function/procedure/trigger có ví dụ gọi và kết quả.
- [ ] Đã mô tả thứ tự chạy và phụ thuộc module.
- [ ] Không đưa mật khẩu, `.env` hoặc dump dữ liệu cá nhân vào commit.

## 4. Quy tắc đặt tên commit

- `feat(database): ...` – thêm chức năng
- `fix(database): ...` – sửa lỗi
- `test(database): ...` – bổ sung test
- `docs: ...` – chỉnh sửa tài liệu

## 5. Kiểm thử âm tính

Một SQL test cố tình vi phạm ràng buộc phải báo lỗi. Ghi rõ `Expected: Error 3819/1644/...` và kết quả thực tế. **Không** tính dấu X đỏ là fail khi lỗi đúng với kỳ vọng.
