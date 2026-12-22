-- ตารางเก็บการติ๊ก รันครั้งเดียวใน Supabase SQL editor
create table if not exists public.ticks (
  id text primary key,
  done boolean not null default false,
  "by" text not null default '',
  at bigint not null default 0
);
alter table public.ticks enable row level security;
-- ใครมีลิงก์ก็อ่านและติ๊กได้ (ตามที่ตกลงไว้) แต่ลบแถวไม่ได้
create policy "anyone can read" on public.ticks for select using (true);
create policy "anyone can tick" on public.ticks for insert with check (char_length(id) < 20 and char_length("by") <= 40);
create policy "anyone can untick" on public.ticks for update using (true) with check (char_length(id) < 20 and char_length("by") <= 40);
alter publication supabase_realtime add table public.ticks;
