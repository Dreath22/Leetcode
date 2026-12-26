/* Write your T-SQL query statement below */
SELECT p.product_name, s.[year], s.price FROM dbo.Product AS p INNER JOIN dbo.Sales AS s ON s.product_id = p.product_id;