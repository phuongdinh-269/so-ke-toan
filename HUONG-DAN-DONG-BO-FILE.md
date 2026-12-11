# Đồng bộ Sổ Kế Toán qua Google Drive (không cần tạo tài khoản)

Cách này dùng một file dữ liệu JSON đặt trong Google Drive. Máy nào mở cùng thư mục/file đó sẽ tự nhận dữ liệu mới. Không cần Supabase, không cần đăng ký tài khoản nào.

> **Trước khi dùng thật:** kết nối thư mục trước, bấm **Xóa toàn bộ** để bỏ dữ liệu mẫu, rồi mới khai báo số dư đầu kỳ. Nếu nhập liệu trước khi kết nối, dữ liệu chỉ nằm trên trình duyệt của máy đó và có thể mất khi xóa lịch sử trình duyệt.
>
> Nếu chọn Supabase thay vì Google Drive, xem `HUONG-DAN-DUNG-THAT.md`.

## Chuẩn bị

- Cài **Google Drive cho máy tính** (Google Drive for desktop) và đăng nhập tài khoản của công ty.
- Dùng **Chrome** hoặc **Edge** bản mới trên máy tính.
- Tạo một thư mục trong Google Drive, ví dụ: `So Ke Toan`.

## Cách 1 (khuyên dùng): chọn thẳng thư mục Google Drive

App sẽ tự tạo và tự dùng file `so-ke-toan-data.json` trong thư mục đó.

### Máy đầu tiên

1. Mở web Sổ Kế Toán.
2. Vào **Dữ liệu & cài đặt**.
3. Ở khung **Đồng bộ qua Google Drive / thư mục chung**, bấm **Chọn thư mục Google Drive**.
4. Chọn thư mục `So Ke Toan` trong Google Drive.
5. Nếu trình duyệt hỏi quyền đọc/ghi, bấm **Cho phép**.

Từ lúc này, mỗi lần sửa dữ liệu, app tự ghi vào file sau khoảng 1 giây.

### Máy thứ hai trở đi

1. Đợi Google Drive đồng bộ file `so-ke-toan-data.json` xuống máy.
2. Mở web Sổ Kế Toán.
3. Vào **Dữ liệu & cài đặt** → **Chọn thư mục Google Drive**.
4. Chọn đúng thư mục `So Ke Toan`.
5. Khi app hỏi, bấm **OK** để tải dữ liệu từ file (thay dữ liệu mẫu trên máy này).

## Cách 2: chọn trực tiếp một file JSON

Dùng khi trình duyệt không hỗ trợ chọn thư mục.

- **Máy đầu tiên:** bấm **Tạo file mới**, chọn thư mục Google Drive, đặt tên `so-ke-toan-data.json`, bấm **Lưu**.
- **Máy khác:** bấm **Mở file có sẵn**, chọn đúng file `so-ke-toan-data.json`, bấm **OK** khi app hỏi tải dữ liệu.

## Các nút khi đã kết nối

- **Lưu ngay:** ghi ngay dữ liệu đang mở vào file, không cần chờ.
- **Tải lại từ file:** đọc lại file để nhận dữ liệu mới từ máy khác.
- **Ngắt kết nối:** chỉ ngắt đồng bộ trên máy này, không xóa file trong Google Drive.

## Lưu ý quan trọng

- **Không sửa cùng lúc trên nhiều máy.** Nên phân công mỗi lúc chỉ một người nhập liệu. Nếu hai máy cùng sửa, app sẽ báo xung đột và cho chọn tải dữ liệu từ file hoặc ghi đè file.
- Mỗi lần mở lại trình duyệt, Chrome/Edge có thể hỏi lại quyền ghi file. Bấm **Kết nối lại** trên banner góc phải.
- Nếu Google Drive đang đồng bộ dở, app sẽ chờ và tự thử lại, không ghi đè lên file đang dở.
- Nếu đổi máy/đổi trình duyệt, chỉ cần chọn lại đúng thư mục hoặc file đó.
- Vẫn nên bấm **Tải bản sao lưu** định kỳ để dự phòng.
- File nằm trong Google Drive nên dữ liệu chỉ chia sẻ cho những ai có quyền truy cập thư mục đó.

## Checklist trước khi dùng thật

- [ ] Cài **Google Drive cho máy tính**, đăng nhập đúng tài khoản công ty.
- [ ] Tạo thư mục `So Ke Toan` trong Google Drive.
- [ ] Máy đầu tiên: mở web → **Dữ liệu & cài đặt** → **Chọn thư mục Google Drive** → chọn đúng thư mục.
- [ ] Kiểm tra góc phải header hiện trạng thái đã kết nối (hoặc tên file `so-ke-toan-data.json`).
- [ ] Bấm **Xóa toàn bộ** để bỏ dữ liệu mẫu (chỉ làm một lần, trước khi nhập liệu thật).
- [ ] Khai báo danh mục (đối tác, nhân viên, hàng hóa, nguyên vật liệu) và số dư đầu kỳ.
- [ ] Mở thử trên máy thứ hai, chọn cùng thư mục và kiểm tra dữ liệu đã đồng bộ.
- [ ] Đặt lịch tải **bản sao lưu JSON** định kỳ (cuối ngày hoặc cuối tuần).
- [ ] Phân công người nhập liệu; mỗi lúc chỉ một máy sửa dữ liệu.

## Dung lượng và bảo mật

- Google Drive miễn phí cho **15GB**, dùng chung với Gmail và Google Photos. Dữ liệu sổ kế toán chỉ là một file JSON vài KB đến vài MB nên không đáng kể.
- File JSON **không được mã hóa**. Chỉ chia sẻ thư mục cho người có trách nhiệm; không để file trong thư mục công khai.
- App chưa hỗ trợ đính kèm ảnh/hóa đơn vào sổ. Nếu cần lưu chứng từ scan, hãy để file trong một thư mục Google Drive riêng.

## Khi nào nên dùng Supabase?

Nếu sau này cần nhiều người sửa cùng lúc, phân quyền tài khoản, hoặc dùng trên điện thoại không cài Google Drive, hãy chuyển sang Supabase theo file `HUONG-DAN-SUPABASE.md`. Hai cách không bật cùng lúc.
