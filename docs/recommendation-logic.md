# Recommendation Logic

## Input

The user enters the amount they want to invest in INR.
The amount must be greater than zero.
Vestra saves the user and amount in `recommendation_requests`.

## Which bonds qualify

A bond qualifies when:

`amount_to_invest >= minimum_purchase_amount`

For example, if the user enters ₹12,000 and a bond’s minimum purchase amount is ₹10,000, that bond qualifies. If the user enters ₹8,000, it does not.

## What Vestra shows

For each qualifying bond, show its name, type, coupon rate, face value,
market price, minimum purchase amount, and maturity date.

For a Treasury Bill, display the coupon as “Not applicable” because its
`coupon_rate` is NULL.

## If nothing qualifies

Show a clear message that no bonds match the entered amount.
Do not present this as a failed purchase; Vestra is showing recommendations,
not completing purchases.

## Sorting

The team still needs to agree how qualifying bonds should be ordered.
Do not assume a ranking rule until the team decides one.

## Recommendation results

Return every bond where `amount_to_invest >= minimum_purchase_amount`.
Order qualifying bonds by priority. The team still needs to decide the priority
rules. No fixed result limit has been decided.

Listing recommended bonds does not automatically compare them. Bond comparison
is a separate feature.