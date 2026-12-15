import os
from contextlib import closing

import psycopg2
from flask import Flask

app = Flask(__name__)


def get_connection():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "localhost"),
        dbname=os.getenv("POSTGRES_DB", "app"),
        user=os.getenv("POSTGRES_USER", "app"),
        password=os.environ["POSTGRES_PASSWORD"],
        connect_timeout=3,
    )


@app.get("/health")
def health():
    return "ok\n"


@app.get("/")
def index():
    with closing(get_connection()) as conn, conn, conn.cursor() as cur:
        cur.execute("SELECT pg_advisory_xact_lock(2026)")
        cur.execute(
            "CREATE TABLE IF NOT EXISTS visits "
            "(id SERIAL PRIMARY KEY, visited_at TIMESTAMP DEFAULT now())"
        )
        cur.execute("INSERT INTO visits DEFAULT VALUES")
        cur.execute("SELECT count(*) FROM visits")
        count = cur.fetchone()[0]
    return f"Hello from Docker! Visits: {count}\n"
