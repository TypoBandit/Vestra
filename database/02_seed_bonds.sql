INSERT INTO bonds (
    name,
    isin,
    bond_type,
    coupon_rate,
    face_value,
    market_price,
    minimum_purchase_amount,
    issue_date,
    maturity_date
)
VALUES
(
    'Synthetic Government Security 2031',
    'SYNTHGSEC001',
    'GOVERNMENT_BOND',
    7.2500,
    10000.00,
    9850.00,
    10000.00,
    DATE '2026-01-01',
    DATE '2031-01-01'
),
(
    'Synthetic Treasury Bill March 2027',
    'SYNTHTBILL01',
    'TREASURY_BILL',
    NULL,
    10000.00,
    9750.00,
    10000.00,
    DATE '2026-12-01',
    DATE '2027-03-01'
),
(
    'Synthetic State Development Loan 2033',
    'SYNTHSDL0001',
    'SDL',
    7.5000,
    10000.00,
    10120.00,
    10000.00,
    DATE '2026-06-01',
    DATE '2033-06-01'
)
ON CONFLICT (isin) DO NOTHING;
SELECT name, isin, bond_type, coupon_rate
FROM public.bonds
ORDER BY name;