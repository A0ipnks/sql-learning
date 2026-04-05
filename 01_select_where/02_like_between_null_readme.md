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
