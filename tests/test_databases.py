import sqlite3
from pathlib import Path

DATABASES = {
    "aero": {
        "script": "src/ddl_scripts/aero.sql",
        "tables": ["Company", "Passenger", "Trip", "Pass_in_trip"],
    },
    "computer_firm": {
        "script": "src/ddl_scripts/computer_firm.sql",
        "tables": ["Product", "PC", "Laptop", "Printer"],
    },
    "painting": {
        "script": "src/ddl_scripts/painting.sql",
        "tables": ["utB", "utQ", "utV"],
    },
    "recycling_firm": {
        "script": "src/ddl_scripts/recycling_firm.sql",
        "tables": ["Income", "Income_o", "Outcome", "Outcome_o"],
    },
    "ships": {
        "script": "src/ddl_scripts/ships.sql",
        "tables": ["Classes", "Battles", "Ships", "Outcomes"],
    },
}


def _test_db_creation(db_name: str):
    db_info = DATABASES.get(db_name)
    script_path = Path(db_info["script"])
    conn = sqlite3.connect(":memory:")

    with open(script_path, "r", encoding="utf-8") as f:
        conn.executescript(f.read())

    cursor = conn.cursor()
    cursor.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = [row[0] for row in cursor.fetchall()]

    for table in db_info["tables"]:
        assert table in tables, f"Table {table} not found in {db_name}"

    first_table = db_info["tables"][0]
    cursor.execute(f"SELECT COUNT(*) FROM {first_table}")
    count = cursor.fetchone()[0]
    assert count > 0, f"No data in {first_table} table"

    conn.close()


def test_aero_db_creation():
    _test_db_creation("aero")


def test_computer_db_creation():
    _test_db_creation("computer_firm")


def test_aero_db_creation():
    _test_db_creation("painting")


def test_aero_db_creation():
    _test_db_creation("recycling_firm")


def test_ships_db_creation():
    _test_db_creation("ships")
