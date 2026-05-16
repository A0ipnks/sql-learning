# LIKE / BETWEEN / NULL

## 学んだこと

- `LIKE` のワイルドカード: `%` は0文字以上の任意文字列、`_` は任意の1文字
- `BETWEEN a AND b` は `>= a AND <= b` と同じ。両端を含む
- `NULL` は `= NULL` では比較できない。必ず `IS NULL` / `IS NOT NULL` を使う
- `IN (...)` は `OR` の簡潔な書き方。値が多い場合は `IN` の方が読みやすい
- `COALESCE(値, デフォルト)` で NULL を別の値に置き換えられる

## NULL の特性

| 操作 | 結果 |
|------|------|
| `NULL = NULL` | UNKNOWN（trueにならない） |
| `NULL IS NULL` | TRUE |
| `NULL + 1` | NULL |
| `COUNT(*)` | NULLも含めてカウント |
| `COUNT(列名)` | NULLを除いてカウント |

## つまずいたポイント

- `WHERE category = NULL` は常に結果が0件になる。必ず `IS NULL` を使う
- `NOT IN` に NULL が含まれるリストを渡すと結果が0件になる（UNKNOWN の影響）

## NULLの深掘り

### NULL爆弾の正体

`NOT IN` のリストに NULL が含まれると、内部的に `<> NULL` という比較が発生する。
`<> NULL` は必ず NULL（UNKNOWN）を返すため、AND 条件が全て UNKNOWN に汚染され、**全件0件**になる。

```sql
-- 危険な例: サブクエリの結果にNULLが含まれると0件になる
SELECT * FROM 社員
WHERE 部署ID NOT IN (SELECT 部署ID FROM 部署);  -- 部署IDにNULLがあると全件0件
```

爆弾になる条件は**演算子の種類ではなく、リストの中身にNULLが含まれるかどうか**。

### 回避策

| 方法 | 書き方 |
|------|--------|
| ① IS NOT NULL でNULLを除外 | `WHERE 部署ID NOT IN (SELECT 部署ID FROM 部署 WHERE 部署ID IS NOT NULL)` |
| ② NOT EXISTS を使う | `WHERE NOT EXISTS (SELECT 1 FROM 部署 WHERE 部署.部署ID = 社員.部署ID)` |
| ③ COALESCE でNULLを別値に置換 | `COALESCE(国名, '') = ''` で NULL と空文字を両方対応 |
