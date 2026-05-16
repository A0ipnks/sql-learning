# SELECT / WHERE / ORDER BY

## 学んだこと

- `SELECT *` は全カラム取得。本番では必要なカラムだけ指定するのが基本（パフォーマンス・可読性）
- `WHERE` の評価順序: `AND` は `OR` より優先される。意図が曖昧な場合は括弧で明示する
- `ORDER BY` は複数キーを指定できる。先に書いたキーが優先
- `AS` で列名に別名をつけると結果が読みやすくなる。計算式にも使える

## 注意点

- `WHERE` と `ORDER BY` を両方使う場合は `WHERE → ORDER BY` の順で書く
- `LIMIT` は `ORDER BY` の後に適用される。順番を間違えると意図しない結果になる
- `price * stock` のような計算式は `SELECT` 句で使えるが、`WHERE` 句では集約関数は使えない

## 躓いたポイント

- 全角スペースの混入によるエラー（例: `CASE　性別` → `CASE 性別`）
- セミコロンの抜け（`BEGIN` → `BEGIN;`）
- `END` の抜け（CASEは必ず `END` とペアで使う）
- カンマの位置ミス（`FROM` の直前にカンマが残る・`SELECT` 句の列間のカンマ抜け）
- `VALUES` と `SELECT` の併用不可（`INSERT INTO ～ SELECT` の形式で書く）

## 重要ポイント

- `ORDER BY` の列番号指定: `ORDER BY 2, 3, 1` = `SELECT` 句の2番目・3番目・1番目の列順に並べる
- NULLとの比較は必ずNULLを返す（`= NULL` → 常にFALSE扱い）→ `IS NULL` / `IS NOT NULL` を使う
