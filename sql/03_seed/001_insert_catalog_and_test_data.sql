INSERT INTO catalog.products (sku, product_name, unit_price, stock_qty)
VALUES
    ('PRD-001', 'Router Empresarial Wi-Fi 6', 149.99, 25),
    ('PRD-002', 'Switch Gestionado 24 Puertos', 320.00, 10),
    ('PRD-003', 'Cable Patch Cat6A 5m', 12.50, 100)
ON CONFLICT (sku) DO NOTHING;

INSERT INTO sales.customers (full_name, email, is_active)
VALUES
    ('Carlos Mendoza', 'carlos.mendoza@example.com', TRUE),
    ('Elena Rojas', 'elena.rojas@example.com', TRUE)
ON CONFLICT (email) DO NOTHING;

INSERT INTO sales.orders (customer_id, order_status, total_amount)
SELECT c.customer_id, 'CONFIRMED', 162.49
FROM sales.customers c
WHERE c.email = 'carlos.mendoza@example.com'
  AND NOT EXISTS (
      SELECT 1
      FROM sales.orders o
      WHERE o.customer_id = c.customer_id
        AND o.total_amount = 162.49
  );

INSERT INTO sales.order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.product_id, 1, p.unit_price
FROM sales.orders o
JOIN sales.customers c ON c.customer_id = o.customer_id
JOIN catalog.products p ON p.sku = 'PRD-001'
WHERE c.email = 'carlos.mendoza@example.com'
  AND NOT EXISTS (
      SELECT 1
      FROM sales.order_items oi
      WHERE oi.order_id = o.order_id
        AND oi.product_id = p.product_id
    
  );