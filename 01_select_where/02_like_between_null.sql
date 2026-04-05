-- ============================================
-- LIKE / BETWEEN / NULL の扱い
-- ============================================

-- === LIKE: パターンマッチ ===
-- 「ノート」で始まる商品
SELECT name FROM products WHERE name LIKE 'ノート%';

-- 「ボード」を含む商品
SELECT name FROM products WHERE name LIKE '%ボード%';

-- 4文字の商品名（_ は任意の1文字）
SELECT name FROM products WHERE name LIKE '____';

-- LIKE の否定
SELECT name FROM products WHERE name NOT LIKE '%PC%';

-- === BETWEEN: 範囲指定 ===
-- 価格が5000円〜50000円の商品（両端を含む）
SELECT name, price
FROM products
WHERE price BETWEEN 5000 AND 50000;

-- 2025年1月中に登録された商品
SELECT name, created_at
FROM products
WHERE created_at BETWEEN '2025-01-01' AND '2025-01-31';

-- BETWEEN の否定
SELECT name, price
FROM products
WHERE price NOT BETWEEN 10000 AND 50000;

-- === IN: 複数値の一致 ===
-- PCまたは家具カテゴリ（OR の簡潔な書き方）
SELECT name, category
FROM products
WHERE category IN ('PC', '家具');

-- IN の否定
SELECT name, category
FROM products
WHERE category NOT IN ('PC');

-- === NULL の扱い ===
-- NULLのテスト用にカラムを追加
ALTER TABLE products ADD COLUMN description VARCHAR(200);
UPDATE products SET description = '高性能モデル' WHERE product_id = 1;
UPDATE products SET description = 'エルゴノミクスデザイン' WHERE product_id = 6;

-- NULL のレコードを取得（= NULL は使えない）
SELECT name, description
FROM products
WHERE description IS NULL;

-- NULL でないレコードを取得
SELECT name, description
FROM products
WHERE description IS NOT NULL;

-- COALESCE: NULL を別の値に置き換える
SELECT
    name,
    COALESCE(description, '説明なし') AS description
FROM products;
