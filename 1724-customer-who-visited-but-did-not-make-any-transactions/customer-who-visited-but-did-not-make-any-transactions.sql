/* Write your T-SQL query statement below */
SELECT 
    v.customer_id, 
    COUNT(*) AS count_no_trans FROM dbo.Visits as v LEFT JOIN dbo.Transactions as t 
    ON v.visit_id = t.visit_id
WHERE t.visit_id IS NULL
GROUP BY v.customer_id
ORDER BY count_no_trans ASC;