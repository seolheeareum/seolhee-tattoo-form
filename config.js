// Supabase 설정 — publishable key를 아래 따옴표 안에 직접 넣어주세요.
// (Supabase 대시보드 → Settings → API Keys → Publishable key 복사)
// publishable key는 브라우저 공개용 키라서 코드에 넣어도 됩니다. RLS 정책이 데이터를 보호합니다.
// Secret key(sb_secret_...)는 절대 여기에 넣지 마세요.
window.SUPABASE_CONFIG = {
  url: "https://nyubsotwhzmnodwnpmse.supabase.co",
  publishableKey: "YOUR_PUBLISHABLE_KEY_HERE"
};
