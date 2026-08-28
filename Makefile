all: install db test

install:
	pip install -e .

db:
	python src/sql_nb_config/db_loader.py

test:
	pytest tests/