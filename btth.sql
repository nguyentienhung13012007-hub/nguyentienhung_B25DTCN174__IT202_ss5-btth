SELECT 
    order_id,
    user_id,
    total_amount,
    status,
    note,
    CASE 
        WHEN total_amount > 4000000 THEN 'nguy hiểm'
        ELSE 'bình thường'
    END AS alert_level
FROM orders
WHERE total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 30
OFFSET 40;