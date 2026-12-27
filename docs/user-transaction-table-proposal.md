# Users and Transactions Table Proposal

## Users

| Field | Proposed type | Rule |
| --- | --- | --- |
| id | BIGINT | Generated primary key |
| name | VARCHAR(150) | Required |
| email | VARCHAR(254) | Required, unique |
| password_hash | TEXT | Required; never store plain-text passwords |

## Transactions

| Field | Proposed type | Rule |
| --- | --- | --- |
| id | BIGINT | Generated primary key |
| user_id | BIGINT | Required; references users(id) |
| bond_id | BIGINT | Required; references bonds(id) |
| transaction_type | VARCHAR(20) | Required; proposed BUY or SELL |
| quantity | NUMERIC(18,4) | Required; greater than zero |
| price | NUMERIC(18,2) | Required; price per unit, proposed positive |
| transaction_date | TIMESTAMPTZ | Required |

## Relationships

- One user can have many transactions.
- One bond can appear in many transactions.
- Each transaction references one user and one bond.

## Decisions to confirm

- Are transactions real trades or simulated trades?
- Are fractional bond units allowed?
- Is price per unit the agreed meaning of `price`?
- Are BUY and SELL the only transaction types?
- Do we need a transaction status?
- Should total amount be calculated or stored?
- Which database engine and ID types are we using?