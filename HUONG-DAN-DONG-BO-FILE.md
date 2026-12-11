# Đồng bộ Sổ Kế Toán qua Google Drive (không cần tạo tài khoản)

Cách này dùng một file dữ liệu JSON đặt trong Google Drive. Máy nào mở cùng file đó sẽ tự nhận dữ liệu mới. Không cần Supabase, không cần đăng ký tài khoản nào.

## Chuẩn bị

- Cài **Google Drive cho máy tính** (Google Drive for desktop) và đăng nhập tài khoản của công ty.
- Dùng **Chrome** hoặc **Edge** bản mới.
- Tạo một thư mục trong Google Drive, ví dụ: `So Ke Toan`.

## Máy đầu tiên (tạo file dữ liệu)

1. Mở web Sổ Kế Toán.
2. Vào **Dữ liệu & cài đặt** (cuối menu hoặc mục Cài đặt).
3. Ở khung **Đồng bộ qua Google Drive / thư mục chung**, bấm **Tạo file mới**.
4. Chọn thư mục `So Ke Toan` trong Google Drive, đặt tên file `so-ke-toan-data.json`, bấm **Lưu**.
5. Nếu trình duyệt hỏi quyền ghi file, bấm **Cho phép**.

Từ lúc này, mỗi lần sửa dữ liệu, app tự ghi vào file sau khoảng 1 giây.

## Máy thứ hai trở đi (mở file có sẵn)

1. Đợi Google Drive đồng bộ file `so-ke-toan-data.json` xuống máy.
2. Mở web Sổ Kế Toán.
3. Vào **Dữ liệu & cài đặt** → **Mở file có sẵn**.
4. Chọn đúng file `so-ke-toan-data.json` trong thư mục Google Drive.
5. Khi app hỏi, bấm **OK** để tải dữ liệu từ file (thay dữ liệu mẫu trên máy này).

## Lưu ý quan trọng

- **Không sửa cùng lúc trên nhiều máy.** Nên phân công mỗi lúc chỉ một người nhập liệu. Nếu hai máy cùng sửa, app sẽ báo xung đột và cho chọn tải dữ liệu từ file hoặc ghi đè file.
- Mỗi lần mở lại trình duyệt, Chrome/Edge có thể hỏi lại quyền ghi file. Bấm **Kết nối lại** trên banner góc phải.
- Nếu đổi máy/đổi trình duyệt, chỉ cần chọn lại đúng file đó.
- Vẫn nên bấm **Tải bản sao lưu** định kỳ để dự phòng.
- File nằm trong Google Drive nên dữ liệu chỉ chia sẻ cho những ai có quyền truy cập thư mục đó.

## Khi nào nên dùng Supabase?

Nếu sau này cần nhiều người sửa cùng lúc, phân quyền tài khoản, hoặc dùng trên điện thoại không cài Google Drive, hãy chuyển sang Supabase theo file `HUONG-DAN-SUPABASE.md`. Hai cách không bật cùng lúc.
