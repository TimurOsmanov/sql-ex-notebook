from sql_nb_config.config import setup_sql_magic


def test_setup_sql_magic_no_ipython():
    result = setup_sql_magic()
    assert result is False
