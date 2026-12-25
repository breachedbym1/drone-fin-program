WITH long_inputs AS (
    SELECT 'low' AS scenario, input, low_case AS value FROM cost_inputs
    UNION ALL
    SELECT 'base', input, base_case FROM cost_inputs
    UNION ALL
    SELECT 'high', input, high_case FROM cost_inputs
),
inputs AS (
    SELECT
        scenario,
        MAX(CASE WHEN input = 'assembly_hours' THEN value END) AS assembly_hours,
        MAX(CASE WHEN input = 'test_hours' THEN value END) AS test_hours,
        MAX(CASE WHEN input = 'assembler_wage' THEN value END) AS assembler_wage,
        MAX(CASE WHEN input = 'technician_wage' THEN value END) AS technician_wage,
        MAX(CASE WHEN input = 'fringe_rate' THEN value END) AS fringe_rate,
        MAX(CASE WHEN input = 'overhead_rate' THEN value END) AS overhead_rate,
        MAX(CASE WHEN input = 'ga_rate' THEN value END) AS ga_rate,
        MAX(CASE WHEN input = 'drones_per_ground_kit' THEN value END) AS drones_per_ground_kit
    FROM long_inputs
    GROUP BY scenario
),
material AS (
    SELECT
        SUM(CASE WHEN category <> 'Ground support' THEN qty_per_unit * unit_price_usd END)::DOUBLE AS parts,
        SUM(CASE WHEN category = 'Ground support' THEN unit_price_usd END)::DOUBLE AS ground_kit
    FROM parts
),
direct AS (
    SELECT
        scenario,
        overhead_rate,
        ga_rate,
        parts,
        ground_kit / drones_per_ground_kit AS ground_share,
        assembly_hours * assembler_wage + test_hours * technician_wage AS wages,
        (assembly_hours * assembler_wage + test_hours * technician_wage) * fringe_rate AS fringe
    FROM inputs
    CROSS JOIN material
),
loaded AS (
    SELECT
        *,
        (wages + fringe) * overhead_rate AS overhead
    FROM direct
)
SELECT
    scenario,
    ROUND(parts, 2) AS parts,
    ROUND(ground_share, 2) AS ground_share,
    ROUND(wages, 2) AS wages,
    ROUND(fringe, 2) AS fringe,
    ROUND(overhead, 2) AS overhead,
    ROUND((parts + ground_share + wages + fringe + overhead) * ga_rate, 2) AS g_and_a,
    ROUND((parts + ground_share + wages + fringe + overhead) * (1 + ga_rate), 2) AS unit_cost
FROM loaded
ORDER BY unit_cost;
