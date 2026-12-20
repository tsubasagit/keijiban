# 掲示板

スレッドの作成と返信ができる掲示板です。投稿は Supabase に保存され、全員で共有されます。

https://tsubasagit.github.io/keijiban/

- ログインなしで誰でも読み書きできます。
- 投稿の編集と削除は、管理者が Supabase の管理画面で行います。
- テーブルと権限は `supabase/schema.sql`、架空のサンプル投稿は `supabase/seed.sql` にあります。
