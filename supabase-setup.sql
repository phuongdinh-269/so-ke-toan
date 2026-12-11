-- ============================================================
-- Sổ Kế Toán - thiết lập Supabase
-- Chạy toàn bộ file này trong Supabase Dashboard > SQL Editor
-- ============================================================

-- Bảng lưu toàn bộ sổ kế toán (1 công ty = 1 dòng, id = 1)
create table if not exists public.ledgers (
  id integer primary key,
  data jsonb not null default '{}'::jsonb,
  version integer not null default 0,
  updated_at timestamptz not null default now()
);

-- Tạo sẵn dòng dữ liệu trống
insert into public.ledgers (id, data, version)
values (1, '{}'::jsonb, 0)
on conflict (id) do nothing;

-- Cấp quyền cho role authenticated (RLS vẫn quyết định dòng nào được thao tác)
grant select, insert, update on public.ledgers to authenticated;

-- Bật Row Level Security
alter table public.ledgers enable row level security;

-- Chỉ người dùng đã đăng nhập mới được đọc/ghi dòng id = 1
drop policy if exists "ledger select" on public.ledgers;
create policy "ledger select" on public.ledgers
  for select to authenticated
  using (id = 1);

drop policy if exists "ledger insert" on public.ledgers;
create policy "ledger insert" on public.ledgers
  for insert to authenticated
  with check (id = 1);

drop policy if exists "ledger update" on public.ledgers;
create policy "ledger update" on public.ledgers
  for update to authenticated
  using (id = 1)
  with check (id = 1);

-- Bật realtime để đồng bộ tức thời giữa các máy
do $$
begin
  alter publication supabase_realtime add table public.ledgers;
exception
  when duplicate_object then null;
  when undefined_object then null;
end $$;
