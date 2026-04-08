-- ============================================
-- JOIN（INNER / LEFT / RIGHT / CROSS）
-- ============================================

-- === テーブル定義 ===
CREATE TABLE customers (
    customer_id  INT PRIMARY KEY,
    name         VARCHAR(50) NOT NULL,
    email        VARCHAR(100),
    region       VARCHAR(50)
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT,
    product_id   INT,
    quantity     INT,
    order_date   DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
    (1, '田中 太郎', 'tanaka@example.com', '東京'),
    (2, '鈴木 花子', 'suzuki@example.com', '大阪'),
    (3, '佐藤 一郎', 'sato@example.com',   '福岡'),
    (4, '高橋 美咲', 'takahashi@example.com', '東京'),
    (5, '渡辺 健',   NULL,                  '名古屋'); -- 注文なし

INSERT INTO orders VALUES
    (101, 1, 1, 2, '2025-03-01'),
    (102, 1, 2, 1, '2025-03-15'),
    (103, 2, 3, 1, '2025-03-20'),
    (104, 3, 4, 3, '2025-04-01'),
    (105, 1, 5, 1, '2025-04-05');

-- === INNER JOIN: 両方に一致するレコードのみ ===
SELECT
    o.order_id,
    c.name          AS 顧客名,
    o.order_date,
    o.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date;

-- === LEFT JOIN: 左テーブルの全レコード + 一致する右テーブル ===
-- 注文がない顧客も含めて表示
SELECT
    c.name          AS 顧客名,
    c.region,
    o.order_id,
    o.order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- === LEFT JOIN: 注文がない顧客のみ抽出 ===
SELECT c.name, c.region
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- === 3テーブルのJOIN ===
SELECT
    o.order_id,
    c.name          AS 顧客名,
    p.name          AS 商品名,
    o.quantity,
    p.price * o.quantity AS 合計金額
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products  p ON o.product_id  = p.product_id
ORDER BY o.order_id;

-- === 顧客ごとの注文回数と合計金額 ===
SELECT
    c.name          AS 顧客名,
    COUNT(o.order_id)               AS 注文回数,
    SUM(p.price * o.quantity)       AS 合計購入金額
FROM customers c
LEFT JOIN orders   o ON c.customer_id = o.customer_id
LEFT JOIN products p ON o.product_id  = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY 合計購入金額 DESC;
