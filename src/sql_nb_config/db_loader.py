#!/usr/bin/env python3
import sqlite3
from pathlib import Path

DDL_SCRIPTS_DIR = Path("src/ddl_scripts")
DATABASES_DIR = Path("src/databases")


def get_project_root() -> Path:
    current = Path(__file__).resolve()
    for parent in current.parents:
        if (parent / "pyproject.toml").exists():
            return parent
    return current.parent.parent.parent


def create_database(sql_path: Path, db_path: Path) -> Path:
    db_path.parent.mkdir(parents=True, exist_ok=True)

    with open(sql_path, "r", encoding="utf-8") as f:
        sql = f.read()

    with sqlite3.connect(str(db_path)) as conn:
        conn.executescript(sql)
        conn.commit()

    return db_path


def create_all_databases() -> list[Path]:
    root = get_project_root()
    ddl_dir = root / DDL_SCRIPTS_DIR
    db_dir = root / DATABASES_DIR

    sql_files = list(ddl_dir.glob("*.sql"))

    created = []

    for sql_path in sql_files:
        db_name = sql_path.stem
        db_path = db_dir / f"{db_name}.db"

        create_database(sql_path, db_path)
        created.append(db_path)

    return created


if __name__ == "__main__":
    create_all_databases()
