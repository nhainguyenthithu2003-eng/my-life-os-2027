# MY LIFE OS 2.1 — Bản công khai, đăng nhập bằng Gmail + mật khẩu

**Ai cũng tự tạo tài khoản được:** chỉ cần Gmail của họ và một mật khẩu tự đặt. Không cần Google Cloud, không cần dịch vụ gửi email.

- **Mỗi tài khoản có kho dữ liệu riêng.** Máy chủ chỉ trả dữ liệu cho đúng tài khoản đang đăng nhập.
- **Một mật khẩu duy nhất** vừa để đăng nhập, vừa là chìa khoá mã hoá dữ liệu (AES-256, mã hoá ngay trên máy người dùng).
- **Nhiều thiết bị, nhiều tài khoản:** đăng nhập cùng email + mật khẩu trên điện thoại, iPad, laptop là thấy cùng dữ liệu, tự đồng bộ. Mỗi máy đổi qua lại giữa các tài khoản được.
- **Nhanh:** dữ liệu được lưu sẵn trên máy, mỗi lần đồng bộ chỉ tải phần thay đổi, mất mạng vẫn mở được.
- **Quên mật khẩu là mất dữ liệu.** Không ai khôi phục được.

Thời gian thiết lập: khoảng 15–20 phút, chủ web chỉ làm **một lần**.

---

## Trong thư mục

| File | Tải lên GitHub? | Công dụng |
|---|---|---|
| `index.html` | ✅ | Toàn bộ ứng dụng (phải điền 2 dòng cấu hình) |
| `supabase.js` | ✅ | Thư viện kết nối |
| `sw.js`, `manifest.webmanifest` | ✅ | Cài như app, mở được khi mất mạng |
| `icon-*.png`, `apple-touch-icon.png` | ✅ | Biểu tượng app |
| `chinh-sach-bao-mat.html` | ✅ | Trang chính sách bảo mật |
| `supabase-setup.sql` | ❌ | Chạy 1 lần trong Supabase |
| `HUONG-DAN.md` | ❌ | File này |

---

## Bước 1 — Supabase

**1.1** Vào <https://supabase.com> → **New project** → đặt tên → chọn Region gần Việt Nam nhất có thể (Singapore, hoặc Tokyo / Seoul) → **Create**.
Bạn cũng có thể dùng lại một dự án Supabase đã có.

**1.2** Vào **SQL Editor → New query** → dán **toàn bộ** file `supabase-setup.sql` → **Run** → thấy *Success*.

**1.3** Lấy 2 giá trị kết nối:
- **Project URL** = `https://` + **Project ID** + `.supabase.co`. Project ID nằm ở **Project Settings → General**.
  Hoặc bấm nút **Connect** ở thanh trên cùng, chép phần sau `SUPABASE_URL=`.
- **Khoá:** vào **Project Settings → API Keys** và chép **Publishable key** (`sb_publishable_...`). Nếu không có, mở tab **Legacy API keys** và chép khoá **anon** (`eyJ...`).
  **Không** dùng khoá *secret* / *service_role*.

**1.4** Tắt xác nhận email: vào **Authentication → Sign In / Providers → Email** → tắt **Confirm email** → **Save**.
Người dùng sẽ vào được ngay sau khi tạo tài khoản, không cần mở email.

---

## Bước 2 — Điền cấu hình

Mở `index.html` bằng Notepad / TextEdit / VS Code. Gần đầu file, sửa 2 dòng:

```js
const SUPABASE_URL = 'https://abcdefghijklmnop.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_xxxxxxxx';
```

Lưu ý: URL không có dấu `/` ở cuối, và giữ nguyên hai dấu nháy `'...'`.

Mở `chinh-sach-bao-mat.html` và thay `EMAIL_LIEN_HE_CUA_BAN` bằng email liên hệ của bạn. Lưu cả hai file.

---

## Bước 3 — GitHub Pages

1. Vào kho `my-life-os` (hoặc tạo mới: **+ → New repository** → **Public**).
2. **Add file → Upload files** → kéo **các file có dấu ✅** vào (kéo các file, không kéo cả thư mục). File trùng tên sẽ tự được thay bằng bản mới → **Commit changes**.
3. **Settings → Pages** → *Deploy from a branch* → `main` / `(root)` → **Save**.
4. Link web: **`https://TEN-TAI-KHOAN.github.io/my-life-os/`**

---

## Bước 4 — Báo link web cho Supabase

Vào **Authentication → URL Configuration**:
- **Site URL:** link web ở trên.
- **Redirect URLs → Add URL:** link web + `**`, ví dụ `https://TEN-TAI-KHOAN.github.io/my-life-os/**`

Bấm **Save**. Mở link web, tạo tài khoản để thử.

---

## Người dùng sử dụng thế nào

1. Mở link web → tab **Tạo tài khoản** → nhập Gmail + mật khẩu → **Tạo tài khoản** → **Tạo không gian của tôi**.
2. Cài như app:
   - **iPhone / iPad:** Safari → **Chia sẻ** → **Thêm vào MH chính**.
   - **Android:** Chrome → **⋮** → **Cài đặt ứng dụng**.
   - **Laptop:** Chrome hoặc Edge → biểu tượng **Cài đặt** trên thanh địa chỉ.
3. Trên thiết bị khác: tab **Đăng nhập** → cùng email + mật khẩu → dữ liệu hiện ra.
4. Đổi mật khẩu: **Cài đặt → Đổi mật khẩu**. Mật khẩu mới áp dụng cho mọi thiết bị.

---

## Quản lý tài khoản (dành cho chủ web)

Vào Supabase → **Authentication → Users**:

| Việc cần làm | Cách làm |
|---|---|
| Xem danh sách tài khoản | Danh sách gồm email, ngày tạo, lần đăng nhập cuối |
| Xoá tài khoản (cả dữ liệu) | Bấm vào tài khoản → **Delete user** |
| Tạo tài khoản cho ai đó | **Add user → Create new user** → nhập email + mật khẩu → tích *Auto Confirm User* |
| Tạm đóng đăng ký mới | **Authentication → Sign In / Providers** → tắt *Allow new users to sign up* |

**Chặn một tài khoản** (chạy trong **SQL Editor**):
```sql
update auth.users set banned_until = '2999-01-01' where email = 'ten@gmail.com';
-- bỏ chặn:
update auth.users set banned_until = null where email = 'ten@gmail.com';
```

**Xem dung lượng từng người** (chạy trong **SQL Editor**):
```sql
select u.email, u.last_sign_in_at, count(v.name) as so_muc,
       pg_size_pretty(coalesce(sum(pg_column_size(v.data)),0)) as dung_luong
from auth.users u left join public.vault v on v.user_id = u.id
group by u.id order by sum(pg_column_size(v.data)) desc nulls last;
```

**Bạn không thể:**
- Đọc nội dung của người dùng: dữ liệu đã được mã hoá.
- Lấy lại mật khẩu cho ai. Đổi mật khẩu đăng nhập trong Supabase cũng **không** mở được dữ liệu cũ.

**Người quên mật khẩu** có hai lựa chọn: tạo tài khoản mới bằng email khác, hoặc nhờ bạn xoá tài khoản cũ để đăng ký lại bằng cùng email. Dữ liệu cũ sẽ mất.

---

## Dung lượng và chi phí

- Gói miễn phí của Supabase: tối đa 2 dự án, mỗi dự án 50.000 người dùng hoạt động/tháng, 500 MB dữ liệu, 5 GB băng thông/tháng. Dự án bị tạm dừng nếu cả tuần không ai dùng.
- Đủ thoải mái cho **vài trăm người dùng thường xuyên**. Theo dõi trong **Reports / Usage**. Khi gần chạm giới hạn, nâng gói Pro. App không cần sửa gì.

## Cập nhật app sau này

Tải file mới đè lên trong GitHub (**Add file → Upload files**). **Nhớ điền lại 2 dòng cấu hình** trong `index.html` trước khi tải lên. Người dùng nhận bản mới khi mở lại app.

*MY LIFE OS · Your Life. Your Plans. Your Future.*
