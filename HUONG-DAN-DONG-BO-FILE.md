# Đồng bộ Sổ Kế Toán qua Google Drive (không cần tạo tài khoản)

Cách này dùng một file dữ liệu JSON đặt trong Google Drive. Máy nào mở cùng thư mục/file đó sẽ tự nhận dữ liệu mới. Không cần Supabase, không cần đăng ký tài khoản nào.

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

## Khi nào nên dùng Supabase?

Nếu sau này cần nhiều người sửa cùng lúc, phân quyền tài khoản, hoặc dùng trên điện thoại không cài Google Drive, hãy chuyển sang Supabase theo file `HUONG-DAN-SUPABASE.md`. Hai cách không bật cùng lúc.
