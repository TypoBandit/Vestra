# Users and Recommendation Requests Proposal

## Users

| Field | Proposed type | Rule |
| --- | --- | --- |
| id | BIGINT | Generated primary key |
| name | VARCHAR(150) | Required |
| email | VARCHAR(254) | Required, unique |
| password_hash | TEXT | Required; never store plain-text passwords |
| created_at | TIMESTAMPTZ | Required; defaults to the account creation time |

## Recommendation Requests

| Field | Proposed type | Rule |
| --- | --- | --- |
| id | BIGINT | Generated primary key |
| user_id | BIGINT | Required; references users(id) |
| amount_to_invest | NUMERIC(18,2) | Required; greater than zero |
| request_date | TIMESTAMPTZ | Required; defaults to the request time |


## Relationships

- One user can have many recommendation requests.
- Each recommendation request belongs to one user.
- Bonds are catalogue records used to calculate recommendations. A request does not reference one specific bond because it may return several matches.



## Decisions to confirm

- Does market_price mean the price per bond unit or another quoted unit?
- What minimum purchase rule should Vestra use when checking the user's amount?
- Should recommendation results be saved? For version 1, the request is saved and results are calculated from the current bond catalogue.
