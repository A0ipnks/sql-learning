# CASE式

## 単純CASEと検索CASEの違い

| 種類 | WHENの後 | 使い所 |
|------|----------|--------|
| 単純CASE | 値のみ（条件式はNG） | 1つのカラム・式と値の完全一致 |
| 検索CASE | 条件式 | BETWEEN・LIKE・複数カラム等 |

### 単純CASE

```sql
CASE 性別
    WHEN '1' THEN '男性'   -- WHENの後は値のみ
    WHEN '2' THEN '女性'
    ELSE '不明'
END
```

### 検索CASE

```sql
CASE
    WHEN 給与 >= 350000 THEN 'A: 高給'   -- WHENの後は条件式
    WHEN 給与 >= 280000 THEN 'B: 中給'
    ELSE 'C: 低給'
END
```

## 躓いたポイント

### 単純CASEでWHEN条件式を書いてしまうエラー

```sql
-- ❌ エラー
CASE COALESCE(書体コード, '1')
    WHEN 書体コード = '1' THEN '明朝'

-- 内部的には以下のような比較になる
-- COALESCE(...) = (書体コード = '1')
-- = 文字列 と boolean を比較しようとして型エラー
```

```sql
-- ✅ 正しい書き方
CASE COALESCE(書体コード, '1')
    WHEN '1' THEN '明朝'   -- WHENの後は値のみ
```

### 単純CASEはカラム名だけでなく式も置ける

```sql
-- SUBSTRING(...)などの式も置ける
CASE SUBSTRING(社員番号, 1, 2)
    WHEN '10' THEN '東京'
    WHEN '20' THEN '大阪'
END
```

## 使い分けの判断基準

| 条件 | 使うべきCASE |
|------|-------------|
| 1つのカラムと値の完全一致 | 単純CASE |
| 複数カラム・LIKE・BETWEEN等 | 検索CASE |
| 迷ったとき | 検索CASEで統一 |

迷ったら検索CASEで統一しておけば間違いない。
