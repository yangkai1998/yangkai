-- 支持「共用码」：一张卡密可被多台设备兑换（如小红书自动发货固定文案），
-- 每台设备独立计完成次数（access_sessions.completion_count 已是按会话计）。
-- 在 Supabase SQL Editor 执行本文件后，管理台即可生成最多绑定 1000 台设备的卡密。

alter table public.access_codes
  drop constraint if exists access_codes_max_redemptions_check;

alter table public.access_codes
  add constraint access_codes_max_redemptions_check
  check (max_redemptions between 1 and 1000);
