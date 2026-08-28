from IPython import get_ipython


def setup_sql_magic(db_path: str = None) -> bool:

    ip = get_ipython()

    if ip is None:
        print("Not Jupyter/IPython env")
        return False

    ip.run_line_magic("reload_ext", "sql")

    ip.run_line_magic("config", 'SqlMagic.style = "_DEPRECATED_DEFAULT"')
    ip.run_line_magic("config", "SqlMagic.feedback = False")
    ip.run_line_magic("config", "SqlMagic.displaycon = False")
    ip.run_line_magic("config", "SqlMagic.autolimit = 0")
    ip.run_line_magic("config", "SqlMagic.displaylimit = None")

    if db_path:
        connection_url = f"sqlite:///{db_path}"
        ip.run_line_magic("sql", connection_url)
    else:
        print("Wrong path")

    print(f"Connecnted to: {db_path}")
    return True
