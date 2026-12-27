# Bonds Table Design Proposal

## Purpose

The bonds table will store information about government bonds available on the Vestra platform.

## Proposed Fields

| Field | Proposed PostgreSQL Data Type | Rules / Constraints |
|---|---|---|
| id | BIGINT | Primary key, auto-generated |
| name | VARCHAR(200) | NOT NULL |
| isin | VARCHAR(12) | UNIQUE, NOT NULL |
| bond_type | VARCHAR(30) | NOT NULL; allowed values need to be defined |
| coupon_rate | NUMERIC(7,4) | May be NULL for Treasury Bills; confirm with team |
| face_value | NUMERIC(18,2) | NOT NULL; must be greater than zero |
| issue_date | DATE | NOT NULL |
| maturity_date | DATE | NOT NULL; must be later than issue_date |

## Important Design Decisions

1. ISIN should be unique because it identifies a specific security.
2. Financial values should use NUMERIC rather than FLOAT to avoid floating-point precision issues.
3. Coupon rate should allow NULL if Treasury Bills are represented without a coupon rate.
4. Maturity date must be later than issue date.
5. The allowed bond_type values need agreement from the team.

## Open Questions

- Should Treasury Bills have a NULL coupon_rate?
- What bond_type values should Vestra support?
- Should face_value have a default value or always be supplied?
- Are any additional fields required by the project roadmap?

## Status

Draft proposal - pending team review. No SQL tables have been created.
