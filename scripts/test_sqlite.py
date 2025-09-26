#!/usr/bin/env python3
"""
Quick smoke test for Task 4 using SQLite in-memory DB.
Executes schema + seed and prints results of a couple of aggregate queries.
"""
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
SQL_DIR = ROOT / "sql"

SCHEMA = SQL_DIR / "schema_sqlite.sql"
SEED = SQL_DIR / "seed.sql"


def run_script(cur, path: Path):
    sql = path.read_text(encoding="utf-8")
    cur.executescript(sql)


def main():
    with sqlite3.connect(":memory:") as conn:
        cur = conn.cursor()
        run_script(cur, SCHEMA)
        run_script(cur, SEED)

        # 1) Total revenue overall
        cur.execute("SELECT ROUND(SUM(quantity * unit_price), 2) FROM sales;")
        total_revenue = cur.fetchone()[0]

        # 2) Orders count per region
        cur.execute(
            """
            SELECT region, COUNT(*) AS orders_count
            FROM sales
            GROUP BY region
            ORDER BY orders_count DESC;
            """
        )
        per_region = cur.fetchall()

        print("Total revenue:", total_revenue)
        print("Orders per region:")
        for region, count in per_region:
            print(f"  - {region}: {count}")


if __name__ == "__main__":
    main()
