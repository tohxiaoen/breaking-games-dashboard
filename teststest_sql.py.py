"""Smoke test: every query runs against a stub schema (no real data needed)."""
import pathlib
import sqlite3

ROOT = pathlib.Path(__file__).resolve().parents[1]
STUB = """
CREATE TABLE shopify_sales (product_title TEXT, net_items_sold INTEGER, total_sales REAL);
CREATE TABLE shopify_orders (order_name TEXT, product_title TEXT);
CREATE TABLE shopify_checkouts (name TEXT, email TEXT, created_at TEXT, lineitem_name TEXT,
  lineitem_quantity INTEGER, billing_country TEXT, discount_code TEXT);
CREATE TABLE meta_campaigns (spend_usd REAL);
"""

db = sqlite3.connect(":memory:")
db.executescript(STUB)
files = sorted((ROOT / "sql").glob("*.sql"))
assert files, "no SQL files found"
for path in files:
    db.executescript(path.read_text())
    print("ok", path.name)

db.executemany("INSERT INTO shopify_checkouts (name, lineitem_quantity) VALUES (?, ?)",
               [("#1", 5), ("#2", 6), ("#2", 9)])
flagged = db.execute((ROOT / "sql/bot_rules.sql").read_text()).fetchall()
assert flagged == [("#2",)], flagged
print("ok bot rule boundary")
