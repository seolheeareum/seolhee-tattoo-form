# Seolhee Tattoo 상담 폼 — 공개 배포 안내

정적 사이트(빌드 없음)입니다. GitHub에 올리고 Vercel에 연결하면 바로 배포됩니다.
제출된 신청은 Supabase `consultations` 테이블과 `reference-photos` 버킷에 저장됩니다.
새 신청 알림 메일 수신 주소: **sseolhee01@gmail.com**

## 파일 목록 (GitHub에 올릴 것)

- `index.html` — 상담 폼 페이지 (영어 UI)
- `config.js` — Supabase 주소 + publishable key 넣는 곳
- `schema.sql` — Supabase 초기 설정 SQL (참고용으로 같이 올려도 됩니다)
- `README.md` — 이 파일

## 배포 순서

### 1. Supabase 설정 (한 번만)
1. Supabase 대시보드 → 프로젝트(`seolheeareum's Project`) → 왼쪽 **SQL Editor** → **New query**
2. `schema.sql` 내용을 전부 붙여넣고 **Run**
   - `consultations` 테이블, RLS 정책(익명 INSERT만 허용), 비공개 버킷 `reference-photos`가 만들어집니다.
3. 왼쪽 **Settings → API Keys**에서 **Publishable key**(`sb_publishable_...`)를 복사해 둡니다.
   - Secret key(`sb_secret_...`)는 절대 코드나 GitHub에 넣지 마세요.

### 2. config.js에 키 넣기
`config.js` 파일을 열어 `YOUR_PUBLISHABLE_KEY_HERE` 자리에 복사한 publishable key를 넣습니다.
publishable key는 브라우저 공개용이라 코드에 있어도 되고, 실제 데이터 보호는 RLS 정책이 합니다.

### 3. GitHub에 업로드
저장소 https://github.com/seolheeareum/seolhee-tattoo-form 에 위 파일 4개를 올립니다.
(GitHub 저장소 화면 → Add file → Upload files 로 끌어다 놓으면 됩니다.)

### 4. Vercel 연결
1. vercel.com 로그인(GitHub 계정) → **Add New → Project**
2. `seolhee-tattoo-form` 저장소 선택 → **Import**
3. Framework Preset은 **Other**, 나머지 설정은 기본값 그대로 → **Deploy**
4. 배포가 끝나면 공개 링크(예: `seolhee-tattoo-form.vercel.app`)가 나옵니다.
   - 환경변수는 필요 없습니다. (키를 config.js에 넣는 방식이라서요.)

### 5. 테스트
공개 링크에서 테스트 신청을 한 번 보내고, Supabase 대시보드 →
**Table Editor → consultations**에 행이 생겼는지, **Storage → reference-photos**에 사진이 올라갔는지 확인합니다.

## 아직 안 된 것 (다음 단계)

- **새 신청 알림 메일**: 폼 제출만으로는 메일이 오지 않습니다. Supabase Database Webhook +
  메일 발송 서비스(Resend 등) 또는 Edge Function 연결이 필요하고, 수신 주소는 sseolhee01@gmail.com입니다.
  그 전까지는 Supabase Table Editor에서 신청을 확인하면 됩니다.
- **관리자 페이지**: 신청 목록·상태 변경 화면은 아직 없습니다. Supabase 대시보드에서 직접 확인·수정합니다.
- 인스타그램 바이오 링크를 공개 링크로 교체하면 고객이 바로 쓸 수 있습니다.

## 주의

- Supabase 무료 플랜은 오래 접속이 없으면 프로젝트가 일시정지될 수 있습니다. 가끔 대시보드에 접속해 주세요.
- 고객 사진 버킷은 비공개입니다. 사진은 Supabase 대시보드 Storage에서 로그인 후 볼 수 있습니다.
