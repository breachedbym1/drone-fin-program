CREATE OR REPLACE TABLE parts AS
SELECT *
FROM read_csv('data/raw/parts.csv', header = true, columns = {
    'part_id': 'VARCHAR',
    'category': 'VARCHAR',
    'part_name': 'VARCHAR',
    'supplier': 'VARCHAR',
    'qty_per_unit': 'INTEGER',
    'unit_price_usd': 'DECIMAL(10,2)',
    'price_date': 'DATE',
    'source_url': 'VARCHAR',
    'lead_time_weeks': 'INTEGER',
    'country_of_origin': 'VARCHAR',
    'single_source': 'BOOLEAN',
    'notes': 'VARCHAR'
});
