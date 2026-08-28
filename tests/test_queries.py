import sqlite3
import pytest
from pathlib import Path


@pytest.fixture
def computer_db():
    conn = sqlite3.connect(":memory:")
    script_path = Path("src/ddl_scripts/computer_firm.sql")
    with open(script_path, "r", encoding="utf-8") as f:
        conn.executescript(f.read())
    yield conn
    conn.close()


def test_task_1(computer_db):
    query = """
    select
        model,
        speed,
        hd
    from pc
    where price < 500
    """

    expected = [
        ("1232", 500, 10.0),
        ("1232", 450, 8.0),
        ("1232", 450, 10.0),
        ("1260", 500, 10.0),
    ]

    result = computer_db.execute(query).fetchall()
    assert result == expected
