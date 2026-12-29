CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE bonds (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    isin VARCHAR(12) NOT NULL UNIQUE,
    bond_type VARCHAR(30) NOT NULL,
    coupon_rate NUMERIC(7,4),
    face_value NUMERIC(18,2) NOT NULL,
    market_price NUMERIC(18,2) NOT NULL,
    minimum_purchase_amount NUMERIC(18,2) NOT NULL,
    issue_date DATE NOT NULL,
    maturity_date DATE NOT NULL,

    CONSTRAINT bonds_isin_format_check
        CHECK (isin ~ '^[A-Z0-9]{12}$'),
    CONSTRAINT bonds_type_check
        CHECK (bond_type IN ('GOVERNMENT_BOND', 'TREASURY_BILL', 'SDL')),
    CONSTRAINT bonds_coupon_rate_check
        CHECK (coupon_rate IS NULL OR coupon_rate >= 0),
    CONSTRAINT bonds_face_value_check
        CHECK (face_value > 0),
    CONSTRAINT bonds_market_price_check
        CHECK (market_price > 0),
    CONSTRAINT bonds_minimum_purchase_check
        CHECK (minimum_purchase_amount > 0),
    CONSTRAINT bonds_maturity_date_check
        CHECK (maturity_date > issue_date),
    CONSTRAINT treasury_bill_coupon_check
        CHECK (bond_type <> 'TREASURY_BILL' OR coupon_rate IS NULL)
);

CREATE TABLE recommendation_requests (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id),
    amount_to_invest NUMERIC(18,2) NOT NULL,
    request_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT recommendation_amount_check
        CHECK (amount_to_invest > 0)
);