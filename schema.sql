-- ============================================================
-- KM Moda Fitness - Schema do Banco de Dados
-- Sistema de Controle de Estoque e Vendas
-- ============================================================

-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS km_moda_fitness;
USE km_moda_fitness;

-- ============================================================
-- TABELA: CATEGORIES (Categorias de Produtos)
-- ============================================================
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_categories_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- TABELA: PRODUCTS (Produtos)
-- ============================================================
CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sku VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  price DECIMAL(10, 2) NOT NULL CHECK (price > 0),
  cost DECIMAL(10, 2) NOT NULL CHECK (cost > 0),
  category_id INT NOT NULL,
  stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
  reorder_level INT NOT NULL DEFAULT 10,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
  INDEX idx_products_sku (sku),
  INDEX idx_products_name (name),
  INDEX idx_products_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- TABELA: CUSTOMERS (Clientes)
-- ============================================================
CREATE TABLE IF NOT EXISTS customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20) UNIQUE,
  address VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  state VARCHAR(2) NOT NULL,
  zip_code VARCHAR(10) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_customers_email (email),
  INDEX idx_customers_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- TABELA: ORDERS (Pedidos)
-- ============================================================
CREATE TABLE IF NOT EXISTS orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL DEFAULT (CURDATE()),
  total_amount DECIMAL(10, 2) NOT NULL CHECK (total_amount >= 0),
  status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT,
  INDEX idx_orders_customer (customer_id),
  INDEX idx_orders_date (order_date),
  INDEX idx_orders_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- TABELA: ORDER_ITEMS (Itens do Pedido)
-- ============================================================
CREATE TABLE IF NOT EXISTS order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price > 0),
  subtotal DECIMAL(10, 2) NOT NULL CHECK (subtotal > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
  INDEX idx_order_items_order (order_id),
  INDEX idx_order_items_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- TABELA: STOCK_MOVEMENTS (Movimentações de Estoque)
-- ============================================================
CREATE TABLE IF NOT EXISTS stock_movements (
  id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  movement_type ENUM('in', 'out', 'adjustment') NOT NULL,
  quantity INT NOT NULL,
  reason VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
  INDEX idx_stock_movements_product (product_id),
  INDEX idx_stock_movements_type (movement_type),
  INDEX idx_stock_movements_date (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- VIEWS (Visualizações para Consultas Comuns)
-- ============================================================

-- View: Produtos com Estoque Baixo
CREATE OR REPLACE VIEW low_stock_products AS
SELECT 
  p.id,
  p.sku,
  p.name,
  c.name AS category,
  p.stock_quantity,
  p.reorder_level,
  (p.reorder_level - p.stock_quantity) AS shortage
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE p.stock_quantity <= p.reorder_level
ORDER BY shortage DESC;

-- View: Resumo de Vendas por Categoria
CREATE OR REPLACE VIEW sales_by_category AS
SELECT 
  c.id,
  c.name,
  COUNT(DISTINCT o.id) AS total_orders,
  COUNT(oi.id) AS total_items,
  SUM(oi.subtotal) AS total_revenue,
  AVG(oi.subtotal) AS avg_item_value
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
LEFT JOIN order_items oi ON p.id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.id
GROUP BY c.id, c.name
ORDER BY total_revenue DESC;

-- View: Clientes com Maior Gasto
CREATE OR REPLACE VIEW top_customers AS
SELECT 
  c.id,
  c.name,
  c.email,
  COUNT(o.id) AS total_orders,
  SUM(o.total_amount) AS total_spent,
  AVG(o.total_amount) AS avg_order_value,
  MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name, c.email
ORDER BY total_spent DESC;

-- View: Margem de Lucro por Produto
CREATE OR REPLACE VIEW product_margins AS
SELECT 
  p.id,
  p.sku,
  p.name,
  p.price,
  p.cost,
  (p.price - p.cost) AS margin,
  ROUND(((p.price - p.cost) / p.price * 100), 2) AS margin_percentage,
  p.stock_quantity
FROM products p
ORDER BY margin_percentage DESC;

-- ============================================================
-- TRIGGERS (Gatilhos para Automatização)
-- ============================================================

-- Trigger: Atualizar total do pedido quando item é adicionado
DELIMITER //
CREATE TRIGGER update_order_total_on_item_insert
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
  UPDATE orders 
  SET total_amount = (
    SELECT SUM(subtotal) FROM order_items WHERE order_id = NEW.order_id
  )
  WHERE id = NEW.order_id;
END //
DELIMITER ;

-- Trigger: Atualizar total do pedido quando item é deletado
DELIMITER //
CREATE TRIGGER update_order_total_on_item_delete
AFTER DELETE ON order_items
FOR EACH ROW
BEGIN
  UPDATE orders 
  SET total_amount = COALESCE((
    SELECT SUM(subtotal) FROM order_items WHERE order_id = OLD.order_id
  ), 0)
  WHERE id = OLD.order_id;
END //
DELIMITER ;

-- Trigger: Registrar movimentação de estoque quando pedido é criado
DELIMITER //
CREATE TRIGGER create_stock_movement_on_order
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
  INSERT INTO stock_movements (product_id, movement_type, quantity, reason)
  VALUES (NEW.product_id, 'out', NEW.quantity, CONCAT('Sale - Order #', NEW.order_id));
  
  UPDATE products 
  SET stock_quantity = stock_quantity - NEW.quantity
  WHERE id = NEW.product_id;
END //
DELIMITER ;

-- ============================================================
-- ÍNDICES ADICIONAIS PARA PERFORMANCE
-- ============================================================

-- Índices para melhorar performance de buscas
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_products_stock ON products(stock_quantity);
CREATE INDEX idx_orders_created_at ON orders(created_at);
CREATE INDEX idx_stock_movements_created_at ON stock_movements(created_at);

-- ============================================================
-- FIM DO SCHEMA
-- ============================================================
