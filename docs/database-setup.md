# Local PostgreSQL Database Setup

This guide helps a teammate create Vestra’s local database with pgAdmin.

The repository contains the SQL instructions. The PostgreSQL database itself stays on the developer’s computer.

## Before you start

You need PostgreSQL and pgAdmin 4 installed, and PostgreSQL must be running.

## 1. Connect pgAdmin to PostgreSQL

Open pgAdmin and connect to your local PostgreSQL server.

For a typical local installation, the connection uses:

- Host: `localhost`
- Port: `5432` (unless your installation uses another port)
- Maintenance database: `postgres`
- Username: the PostgreSQL account you created during installation
- Password: that account’s PostgreSQL password

Do not put your password in this guide or in the Git repository.

## 2. Create or select the Vestra database

In pgAdmin, find the `government_bonds` database.

If it does not exist:

1. Right-click **Databases**.
2. Choose **Create → Database**.
3. Enter `government_bonds` as the name and save.

The SQL files below create tables inside the database; they do not create the database itself.

## 3. Create the tables

1. Select `government_bonds` in pgAdmin and open its **Query Tool**.
2. Open `database/01_schema.sql`.
3. Check that the Query Tool is connected to `government_bonds`.
4. Run the script with **F5**.
5. Refresh **Schemas → public → Tables**.

You should see these three tables:

- `users`
- `bonds`
- `recommendation_requests`

Run this schema script only when setting up a fresh database. If these tables already exist, stop and inspect them instead of rerunning the script.

## 4. Add sample bond records

1. Keep the Query Tool connected to `government_bonds`.
2. Open `database/02_seed_bonds.sql`.
3. Run it with **F5**.

The script adds three synthetic sample bonds: a government bond, a Treasury Bill, and an SDL. These records are for development practice, not real bond offers or current market prices.

## 5. Check the sample records

Run this query:

```sql
SELECT name, isin, bond_type, coupon_rate,
       face_value, market_price, minimum_purchase_amount
FROM public.bonds
ORDER BY name;