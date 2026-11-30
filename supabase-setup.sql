-- =====================================================================
--  MY LIFE OS 2.0 (bản công khai) — thiết lập Supabase. Chạy MỘT lần.
--  Supabase → SQL Editor → New query → dán toàn bộ file → Run
--  Chạy lại nhiều lần cũng an toàn.
-- =====================================================================

-- 1) Bảng lưu dữ liệu ĐÃ MÃ HOÁ của từng người dùng
create table if not exists public.vault (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  name       text        not null check (char_length(name) between 1 and 64),
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, name)
);

-- 2) Bảo mật theo dòng: mỗi tài khoản CHỈ đọc/ghi được dữ liệu của chính mình
alter table public.vault enable row level security;

drop policy if exists "vault_select_own" on public.vault;
drop policy if exists "vault_insert_own" on public.vault;
drop policy if exists "vault_update_own" on public.vault;
drop policy if exists "vault_delete_own" on public.vault;

create policy "vault_select_own" on public.vault
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "vault_insert_own" on public.vault
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "vault_update_own" on public.vault
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "vault_delete_own" on public.vault
  for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.vault from anon;
grant select, insert, update, delete on public.vault to authenticated;

-- 3) Chống lạm dụng khi công khai: giờ máy chủ, giới hạn kích thước & số mục mỗi người
create or replace function public.vault_guard() returns trigger
language plpgsql set search_path = public as $$
begin
  new.updated_at := now();
  if pg_column_size(new.data) > 400000 then
    raise exception 'doc_too_large';
  end if;
  if tg_op = 'INSERT'
     and not exists (select 1 from public.vault v where v.user_id = new.user_id and v.name = new.name)
     and (select count(*) from public.vault v where v.user_id = new.user_id) >= 400 then
    raise exception 'too_many_docs';
  end if;
  return new;
end $$;

drop trigger if exists vault_guard on public.vault;
create trigger vault_guard before insert or update on public.vault
  for each row execute function public.vault_guard();

-- 4) Cho phép người dùng tự xoá tài khoản của CHÍNH MÌNH (nút trong Cài đặt)
create or replace function public.delete_my_account() returns void
language plpgsql security definer set search_path = public, auth as $$
begin
  if auth.uid() is null then raise exception 'not_authenticated'; end if;
  delete from public.vault where user_id = auth.uid();
  delete from auth.users where id = auth.uid();
end $$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
