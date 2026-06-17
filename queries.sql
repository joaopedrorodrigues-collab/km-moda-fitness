-- ============================================================
-- KM Moda Fitness - Queries Comuns de Manipulação de Dados
-- ============================================================

USE km_moda_fitness;

-- ============================================================
-- 1. CONSULTAS (SELECT)
-- ============================================================

-- 1.1 Listar todos os produtos com categoria
SELECT 
  p.id,
  p.sku,
  p.name,
  c.name AS category,
  p.price,
  p.cost,
  p.stock_quantity,
  ROUND(((p.price - p.cost) / p.price * 100), 2) AS margin_percentage
FROM products p
JOIN categories c ON p.category_id = c.id
ORDER BY p.name;

-- 1.2 Produtos com estoque baixo
SELECT * FROM low_stock_products;

-- 1.3 Clientes com maior gasto
SELECT * FROM top_customers;

-- 1.4 Vendas por categoria
SELECT * FROM sales_by_category;

-- 1.5 Margem de lucro por produto
SELECT * FROM product_margins;

-- 1.6 Pedidos de um cliente específico
SELECT 
  o.id,
  o.order_date,
  o.total_amount,
  o.status,
  COUNT(oi.id) AS item_count
FROM orders o
LEFT JOIN order_items oi ON o.id = oi.order_id
WHERE o.customer_id = 1
GROUP BY o.id, o.order_date, o.total_amount, o.status
ORDER BY o.order_date DESC;

-- 1.7 Detalhes de um pedido específico
SELECT 
  oi.id,
  p.sku,
  p.name,
  oi.quantity,
  oi.unit_price,
  oi.subtotal,
  ROUND(((p.price - p.cost) * oi.quantity), 2) AS profit
FROM order_items oi
JOIN products p ON oi.product_id = p.id
WHERE oi.order_id = 1
ORDER BY oi.id;

-- 1.8 Histórico de movimentações de um produto
SELECT 
  sm.id,
  sm.movement_type,
  sm.quantity,
  sm.reason,
  sm.created_at
FROM stock_movements sm
WHERE sm.product_id = 1
ORDER BY sm.created_at DESC;

-- 1.9 Resumo de vendas por data
SELECT 
  DATE(o.order_date) AS sale_date,
  COUNT(o.id) AS total_orders,
  SUM(o.total_amount) AS total_revenue,
  AVG(o.total_amount) AS avg_order_value
FROM orders o
WHERE o.status != 'cancelled'
GROUP BY DATE(o.order_date)
ORDER BY sale_date DESC;

-- 1.10 Produtos mais vendidos
SELECT 
  p.id,
  p.sku,
  p.name,
  SUM(oi.quantity) AS total_sold,
  SUM(oi.subtotal) AS total_revenue,
  ROUND(AVG(oi.unit_price), 2) AS avg_price
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.sku, p.name
ORDER BY total_sold DESC
LIMIT 10;

-- ============================================================
-- 2. INSERÇÃO (INSERT)
-- ============================================================

-- 2.1 Adicionar novo produto
INSERT INTO products (sku, name, description, price, cost, category_id, stock_quantity, reorder_level)
VALUES ('KM-LG-004', 'New Leggings Model', 'Latest leggings design', 94.90, 38.00, 1, 50, 20);

-- 2.2 Adicionar novo cliente
INSERT INTO customers (name, email, phone, address, city, state, zip_code)
VALUES ('João Pereira', 'joao.pereira@email.com', '85987654321', 'Rua X, 999', 'Recife', 'PE', '50000000');

-- 2.3 Criar novo pedido (com itens)
-- Primeiro, inserir o pedido
INSERT INTO orders (customer_id, order_date, total_amount, status)
VALUES (9, CURDATE(), 0, 'pending');

-- Obter o ID do pedido inserido
SET @order_id = LAST_INSERT_ID();

-- Inserir itens do pedido
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
VALUES 
  (@order_id, 1, 1, 89.90, 89.90),
  (@order_id, 2, 1, 79.90, 79.90);

-- O trigger atualizará automaticamente o total_amount

-- 2.4 Registrar entrada de estoque
INSERT INTO stock_movements (product_id, movement_type, quantity, reason)
VALUES (1, 'in', 50, 'Restock purchase from supplier');

-- ============================================================
-- 3. ATUALIZAÇÃO (UPDATE)
-- ============================================================

-- 3.1 Atualizar preço de um produto
UPDATE products
SET price = 99.90, updated_at = CURRENT_TIMESTAMP
WHERE sku = 'KM-LG-001';

-- 3.2 Atualizar estoque de um produto
UPDATE products
SET stock_quantity = stock_quantity + 30, updated_at = CURRENT_TIMESTAMP
WHERE id = 1;

-- 3.3 Atualizar status de um pedido
UPDATE orders
SET status = 'shipped', updated_at = CURRENT_TIMESTAMP
WHERE id = 1;

-- 3.4 Atualizar informações de cliente
UPDATE customers
SET phone = '11999999999', address = 'Nova Rua, 456'
WHERE id = 1;

-- 3.5 Atualizar nível de reposição de produtos de uma categoria
UPDATE products
SET reorder_level = 25
WHERE category_id = 1;

-- 3.6 Aplicar desconto em produtos de uma categoria
UPDATE products
SET price = price * 0.9  -- 10% de desconto
WHERE category_id = 4 AND stock_quantity > 50;

-- ============================================================
-- 4. REMOÇÃO (DELETE)
-- ============================================================

-- 4.1 Cancelar um pedido (soft delete - atualizar status)
UPDATE orders
SET status = 'cancelled'
WHERE id = 7;

-- 4.2 Remover cliente sem pedidos
DELETE FROM customers
WHERE id = 9 AND id NOT IN (SELECT DISTINCT customer_id FROM orders);

-- 4.3 Remover movimentações de estoque antigas (mais de 1 ano)
DELETE FROM stock_movements
WHERE created_at < DATE_SUB(NOW(), INTERVAL 1 YEAR);

-- ============================================================
-- 5. TRANSAÇÕES (ACID)
-- ============================================================

-- 5.1 Criar pedido com validação de estoque
START TRANSACTION;

-- Verificar estoque
SELECT stock_quantity INTO @stock FROM products WHERE id = 1 FOR UPDATE;

IF @stock >= 2 THEN
  -- Inserir pedido
  INSERT INTO orders (customer_id, order_date, total_amount, status)
  VALUES (1, CURDATE(), 0, 'pending');
  
  SET @order_id = LAST_INSERT_ID();
  
  -- Inserir item
  INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
  VALUES (@order_id, 1, 2, 89.90, 179.80);
  
  COMMIT;
ELSE
  ROLLBACK;
  SELECT 'Insufficient stock' AS error;
END IF;

-- 5.2 Transferir estoque entre produtos (ajuste)
START TRANSACTION;

-- Remover de um produto
UPDATE products SET stock_quantity = stock_quantity - 10 WHERE id = 1;
INSERT INTO stock_movements (product_id, movement_type, quantity, reason)
VALUES (1, 'out', 10, 'Transfer to product 2');

-- Adicionar a outro produto
UPDATE products SET stock_quantity = stock_quantity + 10 WHERE id = 2;
INSERT INTO stock_movements (product_id, movement_type, quantity, reason)
VALUES (2, 'in', 10, 'Transfer from product 1');

COMMIT;

-- ============================================================
-- 6. RELATÓRIOS ANALÍTICOS
-- ============================================================

-- 6.1 Dashboard - Resumo de Negócio
SELECT 
  (SELECT COUNT(*) FROM products) AS total_products,
  (SELECT COUNT(*) FROM customers) AS total_customers,
  (SELECT COUNT(*) FROM orders) AS total_orders,
  (SELECT SUM(total_amount) FROM orders WHERE status != 'cancelled') AS total_revenue,
  (SELECT SUM(stock_quantity) FROM products) AS total_stock_value,
  (SELECT COUNT(*) FROM products WHERE stock_quantity <= reorder_level) AS low_stock_count;

-- 6.2 Análise de Lucratividade
SELECT 
  p.id,
  p.sku,
  p.name,
  COUNT(oi.id) AS times_sold,
  SUM(oi.quantity) AS total_quantity,
  SUM(oi.subtotal) AS total_revenue,
  SUM((p.price - p.cost) * oi.quantity) AS total_profit,
  ROUND((SUM((p.price - p.cost) * oi.quantity) / SUM(oi.subtotal) * 100), 2) AS profit_margin
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.sku, p.name
ORDER BY total_profit DESC;

-- 6.3 Análise de Clientes
SELECT 
  c.id,
  c.name,
  COUNT(o.id) AS orders_count,
  SUM(o.total_amount) AS total_spent,
  AVG(o.total_amount) AS avg_order_value,
  MAX(o.order_date) AS last_purchase,
  DATEDIFF(CURDATE(), MAX(o.order_date)) AS days_since_purchase
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
ORDER BY total_spent DESC;

-- 6.4 Performance de Categorias
SELECT 
  c.name AS category,
  COUNT(DISTINCT p.id) AS product_count,
  SUM(p.stock_quantity) AS total_stock,
  COUNT(DISTINCT oi.order_id) AS orders,
  SUM(oi.quantity) AS items_sold,
  SUM(oi.subtotal) AS revenue
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY c.id, c.name
ORDER BY revenue DESC;

-- ============================================================
-- FIM DAS QUERIES
-- ============================================================
