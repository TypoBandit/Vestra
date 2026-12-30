import os

import psycopg
from dotenv import load_dotenv
from fastapi import FastAPI, HTTPException
from psycopg.rows import dict_row

load_dotenv()

app = FastAPI(title="Vestra API")


@app.get("/health")
def health_check():
    return {"status": "ok"}


@app.get("/bonds")
def list_bonds(query: str | None = None, bond_type: str | None = None):
    conditions = []
    values = []

    if query:
        pattern = f"%{query}%"
        conditions.append("(name ILIKE %s OR isin ILIKE %s)")
        values.extend([pattern, pattern])

    if bond_type:
        conditions.append("bond_type = %s")
        values.append(bond_type)

    sql = """
        SELECT id, name, isin, bond_type, coupon_rate,
               face_value, market_price, minimum_purchase_amount,
               issue_date, maturity_date
        FROM public.bonds
    """

    if conditions:
        sql += " WHERE " + " AND ".join(conditions)

    try:
        with psycopg.connect(
            host=os.getenv("DATABASE_HOST"),
            port=os.getenv("DATABASE_PORT"),
            dbname=os.getenv("DATABASE_NAME"),
            user=os.getenv("DATABASE_USER"),
            password=os.getenv("DATABASE_PASSWORD"),
            row_factory=dict_row,
        ) as connection:
            with connection.cursor() as cursor:
                cursor.execute(sql, values)
                return cursor.fetchall()

    except psycopg.Error as error:
        print("Database error:", error)
        raise HTTPException(
            status_code=500,
            detail="Could not read bonds from the database.",
        )