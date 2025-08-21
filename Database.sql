CREATE TABLE Sales (
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    region VARCHAR(50),
    sale_date DATE,
    sale_amount DECIMAL(10, 2)
);

INSERT INTO Sales (product_id, product_name, category, region, sale_date, sale_amount) VALUES
(101, 'Laptop', 'Electronics', 'North', '2025-01-10', 1200.00),
(102, 'Mouse', 'Electronics', 'North', '2025-01-11', 25.00),
(103, 'Desk Chair', 'Furniture', 'South', '2025-01-12', 150.00),
(101, 'Laptop', 'Electronics', 'South', '2025-01-15', 1200.00),
(104, 'Keyboard', 'Electronics', 'North', '2025-01-18', 75.00),
(105, 'Coffee Table', 'Furniture', 'North', '2025-01-20', 200.00),
(101, 'Laptop', 'Electronics', 'West', '2025-01-22', 1200.00),
(103, 'Desk Chair', 'Furniture', 'West', '2025-01-25', 150.00);

SELECT
    COALESCE(region, 'All Regions') AS Region,
    COALESCE(category, 'All Categories') AS Category,
    SUM(sale_amount) AS TotalSales
FROM
    Sales
WHERE
    category IN (
        SELECT DISTINCT category
        FROM Sales
        WHERE region = 'North'
    )
GROUP BY
    ROLLUP(region, category)
ORDER BY
    Region, Category;

SELECT * FROM Sales;
