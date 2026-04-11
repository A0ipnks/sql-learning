-- ============================================
-- GROUP BY / HAVING / 集約関数
-- ============================================

-- === 集約関数の基本 ===
SELECT
    COUNT(*)            AS 総件数,
    COUNT(description)  AS 説明あり件数,   -- NULLを除いてカウント
    SUM(price)          AS 合計金額,
    AVG(price)          AS 平均金額,
    MAX(price)          AS 最高金額,
    MIN(price)          AS 最低金額
FROM products;

-- === GROUP BY: カテゴリ別の集計 ===
SELECT
    category,
    COUNT(*)        AS 件数,
    AVG(price)      AS 平均価格,
    MAX(price)      AS 最高価格,
    SUM(stock)      AS 合計在庫
FROM products
GROUP BY category
ORDER BY 平均価格 DESC;

-- === HAVING: グループ化後の絞り込み ===
-- 平均価格が2万円以上のカテゴリのみ
SELECT
    category,
    AVG(price) AS 平均価格
FROM products
GROUP BY category
HAVING AVG(price) >= 20000;

-- === WHERE と HAVING の組み合わせ ===
-- 在庫10個以上の商品だけを対象に、カテゴリ別の平均価格を出す
-- かつ平均価格1万円以上のカテゴリのみ
SELECT
    category,
    COUNT(*)        AS 件数,
    AVG(price)      AS 平均価格
FROM products
WHERE stock >= 10          -- グループ化前に行を絞り込む
GROUP BY category
HAVING AVG(price) >= 10000 -- グループ化後に絞り込む
ORDER BY 平均価格 DESC;

-- === 顧客ごとの注文集計 ===
SELECT
    c.name                              AS 顧客名,
    COUNT(o.order_id)                   AS 注文回数,
    SUM(p.price * o.quantity)           AS 合計購入金額,
    MAX(o.order_date)                   AS 最終注文日
FROM customers c
INNER JOIN orders   o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id  = p.product_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 2           -- 2回以上注文した顧客のみ
ORDER BY 合計購入金額 DESC;
