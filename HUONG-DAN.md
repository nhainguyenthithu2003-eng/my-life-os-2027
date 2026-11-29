# MY LIFE OS — Đưa lên GitHub và cài như ứng dụng

Bản **độc lập tối đa**: chỉ dùng GitHub để đặt trang web. Không cần Supabase hay Netlify.
Dữ liệu được **mã hoá AES-256** và **chỉ lưu trên từng thiết bị**, không gửi lên bất kỳ máy chủ nào.

---

## Trong thư mục có gì

| File | Công dụng |
|---|---|
| `index.html` | Toàn bộ ứng dụng |
| `sw.js`, `manifest.webmanifest` | Cho phép cài như app và mở được khi mất mạng |
| `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `apple-touch-icon.png` | Biểu tượng app |
| `HUONG-DAN.md` | File bạn đang đọc (không cần tải lên GitHub) |

---

## Bước 1 — Tạo kho trên GitHub

1. Đăng nhập **github.com**.
2. Bấm dấu **+** ở góc trên bên phải → **New repository**.
3. **Repository name:** `my-life-os`
4. Chọn **Public**. Tài khoản miễn phí bắt buộc chọn Public để dùng GitHub Pages.
5. Bấm **Create repository**.

## Bước 2 — Tải file lên

1. Trong trang kho vừa tạo, bấm dòng chữ **uploading an existing file**.
2. Mở thư mục `MY-LIFE-OS` trên máy và **chọn tất cả các file bên trong** (Ctrl+A trên Windows, Cmd+A trên Mac).
   **Kéo các file**, đừng kéo cả thư mục, để `index.html` nằm ngay ngoài cùng của kho.
3. Đợi tải xong, bấm **Commit changes**.

## Bước 3 — Bật trang web

1. Trong kho, vào **Settings** → menu bên trái chọn **Pages**.
2. Mục **Source**: chọn **Deploy from a branch**.
3. Mục **Branch**: chọn **main** và **/ (root)** → **Save**.
4. Đợi 1–2 phút rồi tải lại trang. Phía trên sẽ hiện link:
   **`https://TEN-TAI-KHOAN.github.io/my-life-os/`**

---

## Bước 4 — Cài như ứng dụng

> **Quan trọng với iPhone / iPad:** cài app **trước**, rồi mở app từ màn hình chính để tạo mật khẩu.
> App trên màn hình chính và Safari lưu dữ liệu **riêng** với nhau.

- **iPhone / iPad:** mở link bằng **Safari** → nút **Chia sẻ** (ô vuông có mũi tên lên) → **Thêm vào MH chính** → **Thêm**.
- **Android:** mở bằng **Chrome** → menu **⋮** → **Cài đặt ứng dụng** (hoặc **Thêm vào màn hình chính**).
- **Laptop – Chrome:** bấm biểu tượng **cài đặt** ở cuối thanh địa chỉ, hoặc menu **⋮** → **Truyền, lưu và chia sẻ** → **Cài đặt trang dưới dạng ứng dụng**.
- **Laptop – Edge:** menu **…** → **Ứng dụng** → **Cài đặt trang web này dưới dạng ứng dụng**.
- **Mac – Safari:** menu **Tệp** → **Thêm vào Dock**.

Sau khi cài, app có biểu tượng riêng, chạy toàn màn hình và mở được cả khi không có mạng.

---

## Chuyển dữ liệu giữa các thiết bị

Mỗi thiết bị giữ dữ liệu riêng. Để chuyển:
1. Trên máy cũ: **Cài đặt → Tải file sao lưu**.
2. Gửi file sang máy mới (Zalo, AirDrop, email, USB…).
3. Trên máy mới: mở app → **Cài đặt → Nhập từ file**.

## Cập nhật app sau này

Vào kho trên GitHub → **Add file → Upload files** → kéo file mới vào (ví dụ `index.html`) → **Commit changes**.
Khoảng một phút sau, app trên các thiết bị tự nhận bản mới khi được mở lại.

## Bảo mật — đọc kỹ

- **Quên mật khẩu là mất dữ liệu.** Không ai giải mã giúp được.
- **Sao lưu định kỳ:** vào **Cài đặt → Tải file sao lưu**. File này **không mã hoá**, hãy cất kỹ.
- **Kho GitHub công khai** nghĩa là ai cũng xem được *mã nguồn web*, nhưng **không ai thấy dữ liệu của bạn**, vì dữ liệu chỉ nằm trên thiết bị của bạn.
- App tự khoá sau 10 phút không dùng. Thời gian này đổi được trong Cài đặt.

*MY LIFE OS · Your Life. Your Plans. Your Future.*
