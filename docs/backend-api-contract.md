# Draft Backend API Contract

This document describes the information Vestra’s frontend and backend plan to
exchange. These endpoints are a draft for team review; they are not implemented yet.

## General rules

- Requests and responses use JSON.
- Investment amounts and prices are in INR.
- The backend saves a password hash. It never returns or stores the plain-text password.
- The user ID for a recommendation request comes from the logged-in user.

## 1. Register an account

**POST `/auth/register`**

Request:

```json
{
  "name": "Asha",
  "email": "asha@example.com",
  "password": "example-password"
}
```

Success response, status `201 Created`:

```json
{
  "id": 1,
  "name": "Asha",
  "email": "asha@example.com"
}
```

Possible errors:

- `409 Conflict` — the email is already registered.
- `422 Unprocessable Content` — required information is missing or invalid.

## 2. Log in

**POST `/auth/login`**

Request:

```json
{
  "email": "asha@example.com",
  "password": "example-password"
}
```

A successful response returns the user’s basic information and a login session or token. The team still needs to choose the session or token method.

Possible error:

- `401 Unauthorized` — the email or password is incorrect.

## 3. Request bond recommendations

**POST `/recommendations`**

The backend gets the logged-in user’s ID, saves the amount in `recommendation_requests`, and finds qualifying bonds.

A bond qualifies when:

`amount_to_invest >= minimum_purchase_amount`

The response returns all qualifying bonds, ordered by priority. The team still needs to decide the priority rules. No fixed result limit has been decided.

Request:

```json
{
  "amount_to_invest": 12000
}
```

Success response, status `200 OK`:

```json
{
  "request_id": 12,
  "amount_to_invest": 12000,
  "recommendations": [
    {
      "id": 4,
      "name": "Synthetic Government Security 2031",
      "isin": "SYNTHGSEC001",
      "bond_type": "GOVERNMENT_BOND",
      "coupon_rate": 7.25,
      "face_value": 10000,
      "market_price": 9850,
      "minimum_purchase_amount": 10000,
      "maturity_date": "2031-01-01"
    }
  ]
}
```

If no bonds qualify, return status `200 OK` with an empty `recommendations` list. This means “no matches,” not “purchase failed.”

Possible error:

- `422 Unprocessable Content` — the amount is missing or is not greater than zero.

## 4. Search the bond catalogue

**GET `/bonds?query=treasury&bond_type=TREASURY_BILL`**

`query` and `bond_type` are optional filters. If the user leaves the bond category blank, search across all supported categories.

The response returns matching bond summaries. The team still needs to decide the search result limit and ordering.

The About page can use static frontend content; it does not need a backend endpoint unless the team wants its content to change dynamically.

## 5. View bond details

**GET `/bonds/{bond_id}`**

Returns the selected bond’s details, including its name, ISIN, category, coupon rate, face value, market price, minimum purchase amount, and dates.

Possible error:

- `404 Not Found` — no bond has that ID.

## Scope

These endpoints cover accounts, recommendations, bond search, and bond details.The recommendation endpoint returns every qualifying bond in priority order, with no fixed result limit. The priority rules remain to be decided. Bond comparison is a separate feature and is not part of the recommendation response.

Vestra does not buy or sell bonds, and it does not create a portfolio.