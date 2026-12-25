from pathlib import Path

import duckdb

ROOT = Path(__file__).resolve().parents[1]
SQL = ROOT / "sql"

con = duckdb.connect(str(ROOT / "data" / "drone.duckdb"))
con.execute(f"SET file_search_path = '{ROOT.as_posix()}'")
con.execute((SQL / "01_parts.sql").read_text())
con.execute((SQL / "03_cost_inputs.sql").read_text())

result = con.execute((SQL / "04_unit_cost.sql").read_text()).df()
print(result.set_index("scenario").T.to_string())
