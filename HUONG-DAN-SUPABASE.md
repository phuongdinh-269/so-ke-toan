# Hướng dẫn đưa Sổ Kế Toán vào dùng thực tế (Supabase)

> Chưa muốn tạo tài khoản Supabase? Xem `HUONG-DAN-DONG-BO-FILE.md` để đồng bộ qua Google Drive mà không cần đăng ký.

## 1. Tạo project Supabase (miễn phí)

1. Vào https://supabase.com → đăng ký/đăng nhập → **New project**.
2. Đặt tên (VD: `so-ke-toan`), chọn region **Southeast Asia (Singapore)**, đặt mật khẩu database.
3. Đợi project khởi tạo xong (~2 phút).

## 2. Chạy file SQL

1. Trong project → **SQL Editor** → **New query**.
2. Dán toàn bộ nội dung file `supabase-setup.sql` → bấm **Run**.

## 3. Tạo tài khoản cho từng người

**Cách đơn giản (khuyến nghị):** vào **Authentication → Users → Add user → Create new user**, nhập email + mật khẩu, tích **Auto Confirm User**. Lặp lại cho từng nhân viên.

Sau đó vào **Authentication → Providers → Email**, tắt **Enable Sign-ups** để người ngoài không tự đăng ký được.

## 4. Điền cấu hình vào file HTML

Mở `so-ke-toan-demo.html`, tìm đầu thẻ `<script>` (khoảng dòng 2366):

```js
const SUPABASE_URL = '';       // Project Settings → API → Project URL
const SUPABASE_ANON_KEY = '';  // Project Settings → API → anon public key
```

Điền 2 giá trị lấy từ **Project Settings → API**. Để trống cả 2 = chạy chế độ demo cục bộ như cũ.

## 5. Deploy

```powershell
git add so-ke-toan-demo.html supabase-setup.sql
git commit -m "Add Supabase auth and cloud sync"
git push
```

Vercel tự deploy lại. (Hoặc kéo thả file vào Vercel nếu chưa nối git.)

Nên gắn domain riêng trong Vercel → Settings → Domains để dùng lâu dài.

## Cách hoạt động

- Mỗi máy đăng nhập bằng tài khoản riêng, dữ liệu dùng chung 1 sổ.
- Lưu cục bộ ngay, tự đẩy lên cloud sau ~1 giây (góc phải header hiện trạng thái).
- Máy khác mở sổ sẽ tự nhận dữ liệu mới (realtime + kiểm tra mỗi phút).
- Nếu 2 người sửa cùng lúc: hiện banner cho chọn **Tải dữ liệu mới** hoặc **Ghi đè**.
- Vẫn nên bấm **Dữ liệu & cài đặt → Tải bản sao lưu** định kỳ.

## Lưu ý free tier

- 500MB database, 50.000 user hoạt động/tháng, 2 project — quá đủ cho nội bộ.
- Project **tự ngủ** sau 7 ngày không truy cập; mở lại web là tự bật (dữ liệu giữ nguyên).
- Nên bật nhắc sao lưu: Supabase free không tự backup — tải file JSON định kỳ là đủ.
