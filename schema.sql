-- Seolhee Tattoo 상담 폼 — Supabase 초기 설정
-- 사용법: Supabase 대시보드 → SQL Editor → New query → 이 파일 전체 붙여넣고 Run
-- 한 번만 실행하면 됩니다. (다시 실행해도 오류 없이 지나가도록 작성)

-- 1) consultations 테이블
create table if not exists public.consultations (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name text not null,
  email text not null,
  instagram text,
  city text,
  preferred_dates text,
  subject text,
  size_cm text,
  color text,
  placement text,
  message text,
  reference_photo_paths text[] not null default '{}',
  body_photo_paths text[] not null default '{}',
  status text not null default 'new',        -- new / consulting / deposit_pending / confirmed / closed
  quote_usd text,
  deposit_paid boolean not null default false,
  notes text
);

-- 2) RLS: 익명(anon)은 INSERT만, 조회·수정·삭제는 로그인한 관리자만
alter table public.consultations enable row level security;

drop policy if exists "anon insert only" on public.consultations;
create policy "anon insert only"
  on public.consultations
  for insert
  to anon
  with check (true);

drop policy if exists "authenticated full access" on public.consultations;
create policy "authenticated full access"
  on public.consultations
  for all
  to authenticated
  using (true)
  with check (true);

-- 3) Storage 버킷 reference-photos (비공개)
insert into storage.buckets (id, name, public)
values ('reference-photos', 'reference-photos', false)
on conflict (id) do nothing;

-- 4) Storage 정책: 익명은 업로드(INSERT)만, 열람은 로그인한 관리자만
drop policy if exists "anon upload reference-photos" on storage.objects;
create policy "anon upload reference-photos"
  on storage.objects
  for insert
  to anon
  with check (bucket_id = 'reference-photos');

drop policy if exists "authenticated read reference-photos" on storage.objects;
create policy "authenticated read reference-photos"
  on storage.objects
  for select
  to authenticated
  using (bucket_id = 'reference-photos');

drop policy if exists "authenticated manage reference-photos" on storage.objects;
create policy "authenticated manage reference-photos"
  on storage.objects
  for all
  to authenticated
  using (bucket_id = 'reference-photos')
  with check (bucket_id = 'reference-photos');

-- 참고: 새 신청 알림 메일(sseolhee01@gmail.com)은 별도 설정이 필요합니다.
-- Supabase 대시보드 → Database → Webhooks 에서 consultations INSERT 시
-- 메일 발송 서비스(Resend 등) 또는 Edge Function으로 연결하는 방식입니다. (README 참고)
