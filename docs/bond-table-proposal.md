# Bonds Table Design Proposal

## Purpose

The bonds table will store information about government bonds available on the Vestra platform.

## Proposed Fields

| Field | Proposed PostgreSQL Data Type | Rules / Constraints |
|---|---|---|
| id | BIGINT | Primary key, auto-generated |
| name | VARCHAR(200) | NOT NULL |
| isin | VARCHAR(12) | UNIQUE, NOT NULL; exactly 12 uppercase alphanumeric characters |
| bond_type | VARCHAR(30) | NOT NULL; allowed values: GOVERNMENT_BOND, TREASURY_BILL, SDL |
| coupon_rate | NUMERIC(7,4) | Optional; NULL for Treasury Bills because coupon rate is not applicable. Must be greater than or equal to zero when provided. |
| face_value | NUMERIC(18,2) | NOT NULL; must be greater than zero |
| market_price | NUMERIC(18,2) | Required; current price in INR for one bond unit; greater than zero |
| minimum_purchase_amount | NUMERIC(18,2) | Required; smallest total investment in INR; greater than zero |
| issue_date | DATE | NOT NULL |
| maturity_date | DATE | NOT NULL; must be later than issue_date |

## Important Design Decisions

1. ISIN must be unique and contain exactly 12 uppercase alphanumeric characters.
2. Official ISIN check-digit validation may also be implemented.
3. Financial values will use NUMERIC rather than FLOAT to avoid floating-point precision issues.
4. Vestra will initially support three bond types: GOVERNMENT_BOND, TREASURY_BILL, and SDL.
5. Treasury Bills will have coupon_rate = NULL because a coupon rate is not applicable. NULL does not mean 0%.
6. Coupon rates are stored as percentages: 7.2500 represents 7.25%.
7. Coupon rates must be non-negative when provided. A value of 0.0000 is valid.
8. Face value must always be greater than zero.
9. Maturity date must always be later than issue date.
10. Face value must always be explicitly supplied; no default value will be used.
11. market_price is the current INR price for one bond unit, using the same unit represented by face_value.
12. minimum_purchase_amount is the smallest total INR amount needed for this bond to qualify for a recommendation.
## Open Questions

- Are any additional fields required by the project roadmap?

## Status

Draft proposal - pending team review. No SQL tables have been created.
