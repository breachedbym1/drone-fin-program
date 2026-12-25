CREATE OR REPLACE TABLE cost_inputs AS
SELECT *
FROM read_csv('data/raw/cost_inputs.csv', header = true, columns = {
    'input': 'VARCHAR',
    'unit': 'VARCHAR',
    'low_case': 'DOUBLE',
    'base_case': 'DOUBLE',
    'high_case': 'DOUBLE',
    'basis': 'VARCHAR',
    'source_url': 'VARCHAR',
    'source_date': 'DATE',
    'notes': 'VARCHAR'
});
