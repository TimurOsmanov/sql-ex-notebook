import nbformat
from lint_notebook_sql import extract_sql_from_cell, load_config, fix_sql


def test_extract_sql_from_cell():
    cell = nbformat.v4.new_code_cell()
    cell.source = """%%sql
    SELECT * FROM Product
    WHERE price > 100
    """

    sql, header = extract_sql_from_cell(cell)
    assert header == "%%sql"
    assert "SELECT * FROM Product" in sql
    assert "WHERE price > 100" in sql


def test_extract_sql_from_cell_no_sql():
    cell = nbformat.v4.new_code_cell()
    cell.source = "print('Hello')"

    sql, header = extract_sql_from_cell(cell)
    assert sql is None
    assert header is None


def test_sqlfluff_fix():
    config = load_config()
    sql_code = """
        SELECT model, speed, HD 
        FROM PC
        WHERE price < 500
    """

    expected: str = (
        """select\n    model,\n    speed,\n    hd\nfrom pc\nwhere price < 500\n"""
    )

    fixed = fix_sql(sql_code, config)
    assert fixed == expected
