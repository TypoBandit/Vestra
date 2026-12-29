# Draft Backend API Contract

This document describes the information Vestra’s frontend and backend plan to
exchange. The endpoints are a draft for team review; they are not implemented yet.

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