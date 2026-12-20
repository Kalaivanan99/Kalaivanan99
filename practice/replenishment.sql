-- Replenishment review for a fictional distributor. SQLite 3.
-- Demand is steady in this example. Safety stock is held separately.
WITH stock(sku, on_hand, daily_units, lead_days, safety_units) AS (
 VALUES ('Monitor', 22, 5, 5, 4), ('Cuff', 80, 8, 4, 6),
        ('Scale', 10, 2, 4, 2), ('Case', 16, 0, 3, 2)
), review AS (
 SELECT *, daily_units * lead_days + safety_units AS reorder_point,
        ROUND(1.0 * on_hand / NULLIF(daily_units, 0), 1) AS days_cover
 FROM stock
)
SELECT sku, on_hand, reorder_point, days_cover,
       CASE WHEN daily_units = 0 THEN 'Check demand'
            WHEN on_hand <= reorder_point THEN 'Review order'
            ELSE 'Monitor stock' END AS action
FROM review
ORDER BY on_hand - reorder_point, sku;
