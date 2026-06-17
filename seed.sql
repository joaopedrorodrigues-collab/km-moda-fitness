-- ============================================================
-- KM Moda Fitness - Dados de Exemplo (Seed)
-- ============================================================

USE km_moda_fitness;

-- ============================================================
-- INSERIR CATEGORIAS
-- ============================================================
INSERT INTO categories (name, description) VALUES
('Leggings', 'Calças de treino compressivas e confortáveis'),
('Sports Bras', 'Sutiãs esportivos de suporte'),
('Tops', 'Camisetas e tops para treino'),
('Shorts', 'Shorts esportivos e confortáveis'),
('Hoodies', 'Moletom e jaquetas esportivas'),
('Acessórios', 'Meias, fitas e acessórios');

-- ============================================================
-- INSERIR PRODUTOS
-- ============================================================
INSERT INTO products (sku, name, description, price, cost, category_id, stock_quantity, reorder_level) VALUES
-- Leggings
('KM-LG-001', 'Performance High-Waist Leggings', 'Leggings de cintura alta com compressão', 89.90, 35.00, 1, 128, 20),
('KM-LG-002', 'Seamless Yoga Leggings', 'Leggings sem costura para yoga', 79.90, 30.00, 1, 95, 20),
('KM-LG-003', 'Sculpt Seamless Leggings', 'Leggings esculturais sem costura', 84.90, 32.00, 1, 64, 20),

-- Sports Bras
('KM-SB-001', 'Ultimate Support Sports Bra', 'Sutiã com suporte máximo', 99.90, 40.00, 2, 96, 15),
('KM-SB-002', 'Strappy Back Sports Bra', 'Sutiã com costas abertas', 89.90, 35.00, 2, 8, 15),

-- Tops
('KM-TK-001', 'Active Racerback Tank', 'Regata com costas abertas', 59.90, 22.00, 3, 76, 25),
('KM-TK-002', 'Mesh Insert Sports Top', 'Top com inserção de tela', 69.90, 26.00, 3, 45, 25),

-- Shorts
('KM-SH-001', 'Seamless Biker Shorts', 'Shorts de bicicleta sem costura', 69.90, 26.00, 4, 18, 20),
('KM-SH-002', 'Lightweight Training Shorts', 'Shorts leves para treino', 59.90, 22.00, 4, 52, 20),

-- Hoodies
('KM-HD-001', 'Cropped Performance Hoodie', 'Moletom cropped para treino', 129.90, 50.00, 5, 12, 10),
('KM-HD-002', 'Oversized Athleisure Hoodie', 'Moletom oversized casual', 119.90, 45.00, 5, 34, 10),

-- Acessórios
('KM-AC-001', 'Performance Socks Pack', 'Pacote com 3 pares de meias', 39.90, 15.00, 6, 156, 30);

-- ============================================================
-- INSERIR CLIENTES
-- ============================================================
INSERT INTO customers (name, email, phone, address, city, state, zip_code) VALUES
('Ana Silva', 'ana.silva@email.com', '11987654321', 'Rua A, 123', 'São Paulo', 'SP', '01234567'),
('Bruno Santos', 'bruno.santos@email.com', '21987654321', 'Av. B, 456', 'Rio de Janeiro', 'RJ', '20000000'),
('Carla Oliveira', 'carla.oliveira@email.com', '31987654321', 'Rua C, 789', 'Belo Horizonte', 'MG', '30000000'),
('Diego Costa', 'diego.costa@email.com', '41987654321', 'Av. D, 101', 'Curitiba', 'PR', '80000000'),
('Elisa Martins', 'elisa.martins@email.com', '51987654321', 'Rua E, 202', 'Porto Alegre', 'RS', '90000000'),
('Felipe Rocha', 'felipe.rocha@email.com', '61987654321', 'Av. F, 303', 'Brasília', 'DF', '70000000'),
('Gabriela Lima', 'gabriela.lima@email.com', '71987654321', 'Rua G, 404', 'Salvador', 'BA', '40000000'),
('Henrique Alves', 'henrique.alves@email.com', '81987654321', 'Av. H, 505', 'Fortaleza', 'CE', '60000000');

-- ============================================================
-- INSERIR PEDIDOS
-- ============================================================
INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2026-06-10', 249.70, 'delivered'),
(2, '2026-06-11', 189.80, 'shipped'),
(3, '2026-06-12', 159.80, 'processing'),
(4, '2026-06-13', 299.70, 'pending'),
(5, '2026-06-14', 129.80, 'delivered'),
(1, '2026-06-15', 349.70, 'processing'),
(6, '2026-06-16', 99.90, 'pending'),
(7, '2026-06-16', 169.80, 'processing');

-- ============================================================
-- INSERIR ITENS DOS PEDIDOS
-- ============================================================
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES
-- Pedido 1 (Ana Silva)
(1, 1, 2, 89.90, 179.80),
(1, 6, 1, 59.90, 59.90),

-- Pedido 2 (Bruno Santos)
(2, 2, 1, 79.90, 79.90),
(2, 7, 1, 69.90, 69.90),
(2, 13, 1, 39.90, 39.90),

-- Pedido 3 (Carla Oliveira)
(3, 3, 1, 84.90, 84.90),
(3, 8, 1, 69.90, 69.90),

-- Pedido 4 (Diego Costa)
(4, 4, 1, 99.90, 99.90),
(4, 5, 1, 89.90, 89.90),
(4, 9, 1, 59.90, 59.90),
(4, 13, 1, 39.90, 39.90),

-- Pedido 5 (Elisa Martins)
(5, 10, 1, 129.90, 129.90),

-- Pedido 6 (Ana Silva)
(6, 11, 1, 119.90, 119.90),
(6, 2, 1, 79.90, 79.90),
(6, 6, 1, 59.90, 59.90),
(6, 13, 1, 39.90, 39.90),

-- Pedido 7 (Felipe Rocha)
(7, 4, 1, 99.90, 99.90),

-- Pedido 8 (Gabriela Lima)
(8, 1, 1, 89.90, 89.90),
(8, 7, 1, 69.90, 69.90);

-- ============================================================
-- INSERIR MOVIMENTAÇÕES DE ESTOQUE
-- ============================================================
INSERT INTO stock_movements (product_id, movement_type, quantity, reason) VALUES
-- Entrada de estoque (compras iniciais)
(1, 'in', 150, 'Initial stock purchase'),
(2, 'in', 120, 'Initial stock purchase'),
(3, 'in', 100, 'Initial stock purchase'),
(4, 'in', 110, 'Initial stock purchase'),
(5, 'in', 50, 'Initial stock purchase'),
(6, 'in', 100, 'Initial stock purchase'),
(7, 'in', 80, 'Initial stock purchase'),
(8, 'in', 90, 'Initial stock purchase'),
(9, 'in', 70, 'Initial stock purchase'),
(10, 'in', 50, 'Initial stock purchase'),
(11, 'in', 60, 'Initial stock purchase'),
(12, 'in', 80, 'Initial stock purchase'),
(13, 'in', 200, 'Initial stock purchase'),

-- Saídas por vendas (já registradas automaticamente pelos triggers)
-- Ajustes de inventário
(1, 'adjustment', -5, 'Inventory count adjustment'),
(5, 'adjustment', -2, 'Damaged items removed'),
(9, 'adjustment', -3, 'Inventory count adjustment');

-- ============================================================
-- VERIFICAR DADOS INSERIDOS
-- ============================================================

-- Contar registros
SELECT 'Categories' as table_name, COUNT(*) as count FROM categories
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Customers', COUNT(*) FROM customers
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Stock Movements', COUNT(*) FROM stock_movements;

-- ============================================================
-- FIM DO SEED
-- ============================================================
