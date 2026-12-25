SELECT
    category,
    COUNT(*) AS parts,
    SUM(qty_per_unit * unit_price_usd) AS cost_per_drone
FROM parts
WHERE qty_per_unit IS NOT NULL
GROUP BY category
ORDER BY cost_per_drone DESC NULLS LAST;
