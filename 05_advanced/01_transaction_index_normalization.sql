-- ============================================
-- トランザクション / インデックス / 正規化
-- ============================================

-- =====================
-- トランザクション
-- =====================

-- === 基本的なトランザクション ===
START TRANSACTION;

UPDATE products SET stock = stock - 1 WHERE product_id = 1;
INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date)
VALUES (106, 2, 1, 1, CURDATE());

COMMIT; -- 確定

-- === ロールバック ===
START TRANSACTION;

UPDATE products SET stock = stock - 100 WHERE product_id = 2;

-- 在庫がマイナスになった → 取り消し
ROLLBACK;

-- === SAVEPOINT ===
START TRANSACTION;

UPDATE products SET price = price * 1.1 WHERE category = 'PC';
SAVEPOINT after_pc_update;

UPDATE products SET price = price * 1.1 WHERE category = '家具';
-- 家具の更新だけ取り消し
ROLLBACK TO SAVEPOINT after_pc_update;

COMMIT; -- PCの値上げだけ確定

-- =====================
-- インデックス
-- =====================

-- === インデックスの作成 ===
-- よく WHERE や JOIN の条件に使うカラムに作成する
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_date  ON orders(order_date);

-- 複合インデックス（複数カラムを組み合わせ）
CREATE INDEX idx_orders_customer_product ON orders(customer_id, product_id);

-- === インデックスの確認 ===
SHOW INDEX FROM products;
SHOW INDEX FROM orders;

-- === インデックスの削除 ===
DROP INDEX idx_products_category ON products;

-- =====================
-- 正規化メモ（DDLで確認）
-- =====================

-- 非正規形の例（繰り返しグループあり）
-- orders テーブルに product1, product2, product3 ... を持つ設計は NG

-- 第1正規形（1NF）: 繰り返しグループを排除、各列に1つの値
-- → orders テーブルを1行1商品の構造にする

-- 第2正規形（2NF）: 部分関数従属を排除
-- 複合主キー（order_id, product_id）の場合
-- product_name は product_id だけに依存 → products テーブルに分離

-- 第3正規形（3NF）: 推移関数従属を排除
-- customers テーブルに region_code と region_name を両方持つ場合
-- region_name は customer_id → region_code → region_name と推移している
-- → regions テーブルを別途作成して分離

CREATE TABLE regions (
    region_code  CHAR(3) PRIMARY KEY,
    region_name  VARCHAR(50) NOT NULL
);

-- customers から region_name を削除し region_code で参照
ALTER TABLE customers ADD COLUMN region_code CHAR(3);
ALTER TABLE customers ADD FOREIGN KEY (region_code) REFERENCES regions(region_code);
