from pathlib import Path

import duckdb

ROOT = Path(__file__).resolve().parents[1]

con = duckdb.connect(str(ROOT / "data" / "drone.duckdb"))
con.execute(f"SET file_search_path = '{ROOT.as_posix()}'")
con.execute((ROOT / "sql" / "01_parts.sql").read_text())

print(con.sql((ROOT / "sql" / "02_material_cost.sql").read_text()))
print(f"{con.execute('SELECT COUNT(*) FROM parts').fetchone()[0]} parts loaded")
