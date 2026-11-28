import os
from pathlib import Path
import pytest
import mysql.connector
from dotenv import load_dotenv

load_dotenv(Path(__file__).resolve().parents[1] / '.env')

@pytest.fixture
def db():
    connection = mysql.connector.connect(
        host=os.getenv('MYSQL_HOST', '127.0.0.1'),
        port=int(os.getenv('MYSQL_HOST_PORT', '3307')),
        user=os.getenv('MYSQL_USER', 'portfolio_user'),
        password=os.getenv('MYSQL_PASSWORD', ''),
        database='social_media_db',
        autocommit=False,
    )
    cursor = connection.cursor(buffered=True)
    try:
        yield cursor
    finally:
        connection.rollback()
        cursor.close()
        connection.close()
