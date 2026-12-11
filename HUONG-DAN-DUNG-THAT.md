# Đưa Sổ Kế Toán vào dùng thật — bản Supabase

Tài liệu này dành cho trường hợp dùng **Supabase miễn phí** để nhiều người/nhiều máy cùng dùng một sổ, có đăng nhập riêng. Nếu chỉ muốn dùng một file trong Google Drive, xem `HUONG-DAN-DONG-BO-FILE.md`.

> **Vì sao Supabase?** Dữ liệu sổ kế toán chỉ là JSON vài KB đến vài MB, nên gói free 500MB là quá đủ. Điểm mạnh là có tài khoản riêng, nhiều máy cùng đọc/ghi, không phụ thuộc Google Drive trên từng máy.

## 0. Kết quả cần đạt

- Có project Supabase, bảng `ledgers` và tài khoản cho từng người.
- File HTML đã điền `SUPABASE_URL` và `SUPABASE_ANON_KEY`.
- Web chạy trên HTTPS, mở lên hiện màn hình đăng nhập.
- Đã xóa dữ liệu mẫu, nhập danh mục và số dư đầu kỳ.
- Có lịch tải bản sao lưu JSON định kỳ.

## 1. Tạo project Supabase

1. Vào [supabase.com](https://supabase.com), đăng nhập bằng GitHub/Google/email.
2. Bấm **New project**.
3. Điền:
   - **Name**: `so-ke-toan`
   - **Database Password**: đặt mật khẩu mạnh và lưu lại (app không dùng mật khẩu này, nhưng cần cho quản trị database).
   - **Region**: **Southeast Asia (Singapore)**.
   - **Plan**: **Free**.
4. Bấm **Create new project**, đợi khoảng 2 phút.

## 2. Chạy file SQL

1. Trong project, mở **SQL Editor → New query**.
2. Dán toàn bộ nội dung file `supabase-setup.sql`.
3. Bấm **Run**.
4. Kiểm tra **Table Editor** thấy bảng `ledgers` có 1 dòng `id = 1`.
5. Kiểm tra bảng đã bật **RLS** (Row Level Security).

File SQL tạo bảng, dòng dữ liệu trống, chính sách chỉ người đã đăng nhập mới đọc/ghi, và bật realtime.

## 3. Lấy 2 giá trị cấu hình

Vào **Project Settings → API** (hoặc **Data API**):

- Copy **Project URL**: dạng `https://xxxx.supabase.co`.
- Copy **anon public** key. Dashboard mới có thể ghi là **publishable** key: dạng `sb_publishable_...`.

> **Tuyệt đối không** copy **service_role** / **secret** key vào file HTML. Khóa đó có toàn quyền, lộ là mất dữ liệu. Chỉ dùng anon/publishable.

Gửi 2 giá trị này cho người cấu hình (hoặc tự điền vào file HTML — xem bước 5).

## 4. Tạo tài khoản cho từng người

1. Vào **Authentication → Users → Add user → Create new user**.
2. Nhập email + mật khẩu, tích **Auto Confirm User**.
3. Lặp lại cho từng nhân viên.
4. Vào **Authentication → Providers → Email**, tắt **Enable Sign-ups** / **Allow new users to sign up** để người ngoài không tự đăng ký.

Mỗi người nên có tài khoản riêng; không dùng chung một tài khoản.

## 5. Điền cấu hình vào file HTML

Mở `so-ke-toan-demo.html`, tìm đầu thẻ `<script>` (khoảng dòng 2405):

```js
const SUPABASE_URL = '';
const SUPABASE_ANON_KEY = '';
```

Điền:

```js
const SUPABASE_URL = 'https://xxxx.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_...'; // hoặc anon public key
```

Lưu file. Để trống cả 2 = chế độ demo cục bộ (localStorage), không dùng cho dữ liệu thật.

## 6. Đưa web lên HTTPS

Nếu bạn đã có chỗ deploy bản demo, chỉ cần deploy lại file HTML.

Nếu chưa:

1. Đăng nhập [vercel.com](https://vercel.com) bằng GitHub.
2. **Add New → Project → Import Git Repository** → chọn repo chứa file này.
3. Framework Preset: **Other**; Build Command và Output Directory để trống.
4. Deploy, mở URL `https://...vercel.app`.

Lưu ý: `so-ke-toan.vercel.app` hiện đang chạy **một bản khác** (giao diện TT133), không phải file demo này. Nếu đó là app đang dùng, hãy tạo project mới hoặc gắn tên miền riêng, đừng ghi đè.

## 7. Kiểm tra trước khi nhập liệu thật

1. Mở web bằng **Chrome/Edge** hoặc điện thoại.
2. Đăng nhập bằng tài khoản vừa tạo.
3. Kiểm tra góc phải header hiện email và trạng thái đồng bộ.
4. Thêm một chứng từ thử, mở trên máy thứ hai để xác nhận dữ liệu chung.
5. Vào **Dữ liệu & cài đặt → Xóa toàn bộ** để bỏ dữ liệu mẫu (chỉ làm một lần).
6. Khai báo danh mục và số dư đầu kỳ; chạy song song với sổ cũ ít nhất 1 tháng.

## 8. Vận hành và sao lưu

- **Tránh 2 người sửa cùng lúc.** App có kiểm tra phiên bản và hiện banner xung đột, nhưng vẫn nên phân công một người nhập chính.
- **Tải bản sao lưu JSON định kỳ**: Dữ liệu & cài đặt → Tải bản sao lưu. Supabase free **không tự backup**.
- **Project free tự ngủ sau 7 ngày không truy cập.** Mở lại web hoặc vào dashboard Supabase để đánh thức; dữ liệu giữ nguyên.
- **Giới hạn free**: 500MB database, 50.000 người dùng hoạt động/tháng, 2 project. Với sổ nội bộ, quá đủ.

## 9. Bảo mật và giới hạn

- Mọi tài khoản đã đăng nhập đều có **toàn quyền đọc/ghi/xóa chung một sổ**. Chưa có phân quyền theo vai trò và chưa có nhật ký ai sửa gì. Chỉ cấp tài khoản cho người tin cậy.
- Khi nhân viên nghỉ việc, xóa hoặc vô hiệu hóa tài khoản trong **Authentication → Users**.
- Khóa anon/publishable là khóa công khai, được bảo vệ bởi RLS. Không bao giờ dán `service_role`/secret vào HTML hoặc gửi qua chat.
- Nếu sau này cần phân quyền chi tiết (kế toán trưởng/xem/thêm), nhật ký thao tác hoặc nhiều sổ cho nhiều công ty, cần nâng cấp cấu trúc dữ liệu.

## 10. Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| `relation "public.ledgers" does not exist` | Chưa chạy `supabase-setup.sql` đúng project. Chạy lại. |
| `new row violates row-level security policy` | Chưa đăng nhập, hoặc SQL chưa tạo policy. Chạy lại file SQL. |
| `Invalid API key` | Sai URL/key, hoặc dán thừa dấu cách/xuống dòng. Kiểm tra lại 2 dòng cấu hình. |
| Đăng nhập báo “Email not confirmed” | Tạo user với **Auto Confirm User**, hoặc xác nhận email trong Authentication → Users. |
| Không thấy dữ liệu mới ở máy khác | Chờ 1–2 giây; app tự kiểm tra mỗi phút. Kiểm tra mạng và trạng thái đồng bộ góc phải. |
| Project bị tạm dừng | Vào dashboard Supabase bấm restore, rồi tải lại web. |
| Quên mật khẩu | Admin đặt lại mật khẩu trong Authentication → Users (app chưa có nút quên mật khẩu). |

## Checklist trước khi dùng thật

- [ ] Đã tạo project Supabase và chạy `supabase-setup.sql`.
- [ ] Đã tạo tài khoản cho từng người, bật Auto Confirm.
- [ ] Đã tắt đăng ký tự do.
- [ ] Đã điền `SUPABASE_URL` và `SUPABASE_ANON_KEY`.
- [ ] Web đã deploy HTTPS, hiện màn hình đăng nhập.
- [ ] Đã đăng nhập thử trên 2 máy và thấy dữ liệu chung.
- [ ] Đã bấm **Xóa toàn bộ** dữ liệu mẫu.
- [ ] Đã nhập danh mục và số dư đầu kỳ.
- [ ] Đã đặt lịch tải bản sao lưu JSON.
- [ ] Đã phân công người nhập liệu chính.

## Nhập / xuất Excel

Vào **Dữ liệu & cài đặt → Nhập / xuất Excel**:

- **Xuất Excel**: tải một file `.xlsx` gồm nhiều sheet (đối tác, nhân viên, hàng hóa, NVL, định mức, phiếu bán/nhập, thu chi, chi phí, sản xuất, tạm ứng, tồn kho, ngân hàng, số dư đầu kỳ).
- **Tải file mẫu nhập**: tải file mẫu đúng định dạng để điền danh mục và số dư đầu kỳ.
- **Nhập từ Excel**: chọn file mẫu đã điền. App kiểm tra lỗi, hiện xem trước số dòng, tự tải bản sao lưu JSON rồi mới ghi.

Hiện import hỗ trợ **danh mục + số dư đầu kỳ**. Nhập chứng từ bán/nhập/thu chi từ Excel là giai đoạn tiếp theo; cần file mẫu riêng vì mỗi phiếu có nhiều dòng hàng và thanh toán.

Trước khi nhập lần đầu, hãy bấm **Xóa toàn bộ** để bỏ dữ liệu mẫu. Nếu mã đã tồn tại, app cập nhật dòng đó; mã mới sẽ được tạo mới.

## Sao lưu tự động ra thư mục

Vào **Dữ liệu & cài đặt → Sao lưu tự động ra thư mục**:

- Bấm **Chọn thư mục sao lưu**, chọn một thư mục trong Google Drive/OneDrive hoặc thư mục trên máy.
- Mỗi khi lưu dữ liệu, app tự ghi file `so-ke-toan-backup-YYYY-MM-DD.json` vào thư mục đó và giữ **30 ngày gần nhất**.
- Nếu mở lại trình duyệt mà bị hỏi quyền, bấm **Kết nối lại**.
- Nút **Sao lưu ngay** để ghi ngay; nút **Tắt** để ngừng tự động (file đã ghi vẫn giữ nguyên).

Vẫn nên bấm **Tải bản sao lưu** định kỳ để có thêm một bản JSON độc lập.

## Lưu ý nghiệp vụ

Đây là sổ kế toán **nội bộ**, chưa thay thế phần mềm hóa đơn điện tử/phần mềm kế toán theo quy định. Nên nhờ kế toán đối chiếu công thức, số dư và báo cáo trước khi dùng chính thức. Báo cáo in hiện chưa có tên công ty/địa chỉ/MST; nếu cần in chính thức, hãy bổ sung trước.
