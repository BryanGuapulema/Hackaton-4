-- Crear esquema (si no existe)
CREATE SCHEMA IF NOT EXISTS demo_retail_v;

-- Vista base: v_transactions_masked
--   Propósito: mostrar todos los campos de la tabla, pero con el cliente anonimizado (solo inicial y apellido).
DROP VIEW IF EXISTS demo_retail_v.v_transactions_masked;

CREATE VIEW demo_retail_v.v_transactions_masked AS
SELECT
  transaction_id,
  category,
  item,
  price_per_unit,
  quantity,
  total_spent,
  payment_method,
  location,
  transaction_date,
  discount_applied,
  CONCAT(
    UPPER(SUBSTRING(TRIM(customer),1,1)), '. ',
    UPPER(SUBSTRING_INDEX(TRIM(customer),' ', -1))
  ) AS customer_masked
FROM demo_retail.retail_transactions;


-- Vista de ventas por categoría: v_sales_by_category
---- Propósito: analizar qué categorías generan más ingresos.

DROP VIEW IF EXISTS demo_retail_v.v_transactions_masked;
CREATE VIEW demo_retail_v.v_sales_by_category AS
SELECT
  category,
  COUNT(DISTINCT transaction_id) AS total_transactions,
  SUM(quantity) AS total_items_sold,
  SUM(total_spent) AS total_sales,
  ROUND(AVG(total_spent),2) AS avg_ticket
FROM demo_retail.retail_transactions
GROUP BY category
ORDER BY total_sales DESC;


-- Vista de ventas mensuales: v_sales_by_month
---- Propósito: evaluar la evolución temporal de las ventas.

DROP VIEW IF EXISTS demo_retail_v.v_sales_by_month;
CREATE VIEW demo_retail_v.v_sales_by_month AS
SELECT
  DATE_TRUNC('month', transaction_date)                                     AS month_start,
  DATE_FORMAT(DATE_TRUNC('month', transaction_date), '%Y-%m')               AS `year_month`,
  SUM(total_spent)                                                          AS total_sales,
  COUNT(DISTINCT transaction_id)                                            AS num_transactions,
  ROUND(AVG(total_spent), 2)                                                AS avg_ticket
FROM demo_retail.retail_transactions
GROUP BY DATE_TRUNC('month', transaction_date);


-- Vista por método de pago: v_sales_by_payment_method
---- Propósito: comparar el uso de medios de pago y su impacto en ventas.
DROP VIEW IF EXISTS demo_retail_v.v_sales_by_payment_method;

CREATE VIEW demo_retail_v.v_sales_by_payment_method AS
SELECT
  payment_method,
  COUNT(DISTINCT transaction_id) AS num_transactions,
  SUM(total_spent) AS total_sales,
  ROUND(AVG(total_spent),2) AS avg_ticket
FROM demo_retail.retail_transactions
GROUP BY payment_method
ORDER BY total_sales DESC;


-- Vista por ubicación: v_sales_by_location
---- Propósito: comparar desempeño entre ventas Online y In-store.
DROP VIEW IF EXISTS demo_retail_v.v_sales_by_location;
CREATE VIEW demo_retail_v.v_sales_by_location AS
SELECT
  location,
  COUNT(DISTINCT transaction_id) AS num_transactions,
  SUM(total_spent) AS total_sales,
  SUM(quantity) AS total_items_sold,
  ROUND(AVG(total_spent),2) AS avg_ticket
FROM demo_retail.retail_transactions
GROUP BY location
ORDER BY total_sales DESC;

-- Vista general de KPIs: v_kpi_overview
---- Propósito: mostrar indicadores globales de la base.
DROP VIEW IF EXISTS demo_retail_v.v_kpi_overview;
CREATE VIEW demo_retail_v.v_kpi_overview AS
SELECT
  COUNT(DISTINCT transaction_id) AS total_transactions,
  COUNT(DISTINCT customer) AS total_customers,
  SUM(quantity) AS total_items_sold,
  SUM(total_spent) AS total_sales,
  ROUND(AVG(total_spent),2) AS avg_ticket,
  ROUND(AVG(price_per_unit),2) AS avg_price_unit,
  ROUND(100 * SUM(CASE WHEN discount_applied > 0 THEN 1 ELSE 0 END) / COUNT(*),2) AS pct_with_discount
FROM demo_retail.retail_transactions;
