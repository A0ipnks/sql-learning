-- ============================================
-- サブクエリ / 相関サブクエリ / EXISTS
-- ============================================

-- === スカラーサブクエリ（WHERE句） ===
-- 全商品の平均価格より高い商品
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- === スカラーサブクエリ（SELECT句） ===
-- 各商品と全体平均価格の差を表示
SELECT
    name,
    price,
    (SELECT AVG(price) FROM products)       AS 全体平均,
    price - (SELECT AVG(price) FROM products) AS 平均との差
FROM products
ORDER BY 平均との差 DESC;

-- === インラインビュー（FROM句のサブクエリ） ===
-- カテゴリごとの最高価格商品を取得
SELECT p.name, p.category, p.price
FROM products p
INNER JOIN (
    SELECT category, MAX(price) AS max_price
    FROM products
    GROUP BY category
) cat_max
ON p.category = cat_max.category AND p.price = cat_max.max_price;

-- === 相関サブクエリ ===
-- 自分のカテゴリ内の平均価格より高い商品
SELECT name, category, price
FROM products p_outer
WHERE price > (
    SELECT AVG(price)
    FROM products p_inner
    WHERE p_inner.category = p_outer.category  -- 外側のクエリを参照
)
ORDER BY category, price DESC;

-- === EXISTS ===
-- 1回以上注文された商品のみ表示
SELECT name, price
FROM products p
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.product_id = p.product_id
);

-- === NOT EXISTS ===
-- 一度も注文されていない商品
SELECT name, price
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.product_id = p.product_id
);

-- === IN vs EXISTS の使い分け ===
-- IN: サブクエリの結果がNULLを含む場合は注意
-- EXISTS: レコードの存在確認に特化。一般的にパフォーマンスが良い

-- IN で書いた場合（同じ結果）
SELECT name, price
FROM products
WHERE product_id IN (
    SELECT DISTINCT product_id FROM orders
);
