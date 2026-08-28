## Sql-ex-notebook

A Jupyter Notebook environment for solving tasks from [sql-ex.ru](https://www.sql-ex.ru/).<br>
Designed to provide a more comfortable way to learn SQL — all in one place: solve problems,<br>lint your code and store your solutions within a single project.<br>
Databases are created automatically.<br><br>

![alt text](src/sql-notebook.png)<br>

With `lint_notebook_sql.py`, you can lint your notebooks using a specified SQL dialect and options, e.g.:
```bash
python src/lint_notebook_sql.py src/solved_nb/computer_firm.ipynb --fix
```
or all in dir:
```
python src/lint_notebook_sql.py src/solved_nb/ --fix
```


## Install
Linux:<br>
```bash
make
```

Win:<br>
```powershell
pip install -e .
python src/sql_nb_config/db_loader.py
pytest tests/
```

## Tree
```
│   .sqlfluff
│   Makefile
│   pyproject.toml
│   README.md
├───src
│   │   lint_notebook_sql.py
│   │
│   ├───databases (auto created)
│   │       : aero.db, computer_firm.db, painting.db, recycling_firm.db, ships.db
│   │       
│   ├───ddl_scripts
│   │       : aero.sql, computer_firm.sql, painting.sql, recycling_firm.sql, ships.sql
│   │       
│   ├───raw_nb
│   │       : aero.ipynb, computer_firm.ipynb, painting.ipynb, recycling_firm.ipynb, ships.ipynb
│   │       
│   ├───solved_nb 
│   │       : aero.ipynb, computer_firm.ipynb, painting.ipynb, recycling_firm.ipynb, ships.ipynb
│   │       
│   └───sql_nb_config
│           config.py
│           db_loader.py
│           __init__.py
│
└───tests 
        test_config.py
        test_databases.py
        test_linter.py
        test_queries.py
```


