-- ============================================
-- SELECT / WHERE / ORDER BY の基本
-- ============================================

-- === テーブル定義 ===
CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    category     VARCHAR(50),
    price        INT,
    stock        INT,
    created_at   DATE
);

INSERT INTO products VALUES
    (1, 'ノートPC',     'PC',       120000, 15, '2025-01-10'),
    (2, 'マウス',       'PC',         3000, 80, '2025-02-01'),
    (3, 'モニター',     'PC',        45000, 20, '2025-01-20'),
    (4, 'キーボード',   'PC',         8000, 50, '2025-03-05'),
    (5, 'デスク',       '家具',       35000,  8, '2025-02-15'),
    (6, 'チェア',       '家具',       60000,  5, '2025-01-30'),
    (7, 'ヘッドセット', '周辺機器',   12000, 30, '2025-03-10');

-- === 全件取得 ===
SELECT * FROM products;

-- === カラム指定 ===
SELECT name, price, stock FROM products;

-- === WHERE: 単一条件 ===
-- 価格が1万円以上
SELECT name, price
FROM products
WHERE price >= 10000;

-- === WHERE: 複数条件（AND / OR） ===
-- PCカテゴリかつ価格1万円未満
SELECT name, category, price
FROM products
WHERE category = 'PC' AND price < 10000;

-- PCまたは周辺機器
SELECT name, category
FROM products
WHERE category = 'PC' OR category = '周辺機器';

-- === ORDER BY ===
-- 価格の降順
SELECT name, price
FROM products
ORDER BY price DESC;

-- カテゴリ昇順 → 価格降順（複数キー）
SELECT name, category, price
FROM products
ORDER BY category ASC, price DESC;

-- === LIMIT ===
-- 価格TOP3
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- === 別名（AS） ===
SELECT
    name                    AS 商品名,
    price                   AS 単価,
    stock                   AS 在庫数,
    price * stock           AS 在庫金額
FROM products
ORDER BY 在庫金額 DESC;
