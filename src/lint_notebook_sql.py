#!/usr/bin/env python3
import sys
import argparse
from pathlib import Path
import sqlfluff
import nbformat
from sqlfluff.core import FluffConfig


def load_config(config_path: str = None) -> FluffConfig:
    if config_path and Path(config_path).exists():
        return FluffConfig.from_path(str(Path(config_path).parent))

    if Path(".sqlfluff").exists():
        return FluffConfig.from_path(".")

    return FluffConfig()


def extract_sql_from_cell(cell) -> tuple:
    source = cell.source
    lines = source.splitlines()

    if not lines or not lines[0].strip().startswith("%%sql"):
        return None, None

    header_line = lines[0]
    sql_lines = lines[1:]
    sql_code = "\n".join(sql_lines).strip()

    return sql_code, header_line


def fix_sql(sql_code, config, dialect="sqlite"):
    return sqlfluff.fix(sql_code, config=config, dialect=dialect)


def lint_notebook(
    notebook_path: Path,
    dialect: str = "sqlite",
    fix: bool = False,
    config_path: str = None,
) -> bool:
    config = load_config(config_path)

    with open(notebook_path, "r", encoding="utf-8") as f:
        nb = nbformat.read(f, as_version=4)

    has_errors = False
    has_changes = False

    for _, cell in enumerate(nb.cells):
        if cell.cell_type != "code":
            continue

        sql_code, header = extract_sql_from_cell(cell)
        if sql_code is None:
            continue

        if not sql_code.strip():
            continue

        lint_result = sqlfluff.lint(sql_code, dialect=dialect, config=config)

        if lint_result:
            has_errors = True

            if fix:
                try:
                    fixed_sql = sqlfluff.fix(sql_code, dialect=dialect, config=config)
                    if fixed_sql and fixed_sql != sql_code:
                        new_source = header + "\n\n" + fixed_sql[:-1]
                        cell.source = new_source
                        has_changes = True

                except Exception as e:
                    print(f"Error: {e}")

    if has_changes and fix:
        with open(notebook_path, "w", encoding="utf-8") as f:
            nbformat.write(nb, f)

    return has_errors


def process_paths(
    paths: list, dialect: str = "sqlite", fix: bool = False, config_path: str = None
) -> int:

    for path in paths:
        path_obj = Path(path)

        if not path_obj.exists():
            continue

        if path_obj.is_dir():
            ipynb_files = list(path_obj.glob("*.ipynb"))
            if not ipynb_files:
                continue

            for file in ipynb_files:
                lint_notebook(file, dialect, fix, config_path)
                print(f"{file} fixed")
        else:
            if path_obj.suffix != ".ipynb":
                continue

            lint_notebook(path_obj, dialect, fix, config_path)


def main():
    parser = argparse.ArgumentParser(description="Lint sql notebook")
    parser.add_argument(
        "paths",
        nargs="+",
        type=str,
    )
    parser.add_argument(
        "--dialect",
        default="sqlite",
        choices=["sqlite", "postgres", "mysql", "ansi"],
    )
    parser.add_argument(
        "--fix",
        action="store_true",
    )
    parser.add_argument(
        "--config",
    )

    args = parser.parse_args()
    process_paths(args.paths, args.dialect, args.fix, args.config)


if __name__ == "__main__":
    sys.exit(main())
