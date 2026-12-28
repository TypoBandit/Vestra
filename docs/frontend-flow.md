# Vestra -- Frontend Flow (Version 1)

**Status:** Draft for team review\
**Scope:** Frontend user journey and screens for Version 1\
**Note:** Framework selection is intentionally not included here. The
flow is framework-independent.

## 1. Navigation

The main navigation contains:

-   Home
-   Search
-   About
-   Profile

Users can browse the Home, Search, and About sections without logging
in. Login is required for personalised recommendations and for opening
bond details from Search.

## 2. Home page

The Home page contains:

-   Vestra logo and navigation.
-   A short introduction (approximately two lines) explaining what
    Vestra does.
-   A recommendation form where the user enters:
    -   Investment amount.
    -   Preferred bond category.
-   A **Get Recommendations** button.

The Home page will not include an Explore All Bonds section in
Version 1. Bond browsing is handled through Search.

## 3. Authentication

### Login

-   Login opens in a modal over the current page.
-   The login form uses email and password.
-   The modal includes a link to Sign Up.
-   A user who is already logged in remains logged in while navigating
    Vestra and does not need to log in again for each personalised
    action.
-   The user can end the session using Log Out.
-   Authentication should use a secure session or token with appropriate
    security and expiry controls.

### Sign up

Proposed signup fields:

-   Name -- required.
-   Email -- required and unique.
-   Password -- required; the backend must store a secure password hash,
    never the plaintext password.

After successful signup, the user is automatically logged in.

### Forgot password

The proposed password-recovery flow is:

1.  User selects Forgot Password.
2.  Vestra sends an OTP to the user's registered email.
3.  User verifies the OTP.
4.  User sets a new password.

The OTP is for password recovery; normal login uses email and password.

### Preserving the user's action

If a guest clicks Get Recommendations:

1.  The login modal opens.
2.  The user's entered amount and selected filters are preserved.
3.  After successful login or signup, the modal closes.
4.  Vestra continues the original recommendation request.

If a guest clicks View Details on a Search result:

1.  The login modal opens.
2.  After successful authentication, Vestra opens the selected bond's
    simple details view.

## 4. Search page

Users can browse available government bonds without logging in.

### Search and filters

-   Search by bond name or tender/issue identifier.
-   Filter by bond category:
    1.  Dated G-Secs (Central Government Bonds)
    2.  Treasury Bills (T-Bills)
    3.  State Development Loans (SDLs)

### Search result cards

Version 1 cards show:

-   Maturity.
-   Face value.
-   Coupon rate, where applicable.
-   View Details action.

Some instruments, such as Treasury Bills, do not use a conventional
coupon rate. The interface should handle this appropriately rather than
displaying an incorrect value.

### No search results

Keep the search bar and category filter visible and show:

> Sorry, we couldn't find the result.

The user can change the query or filter and search again.

### Search details view

For Version 1, Search opens a **simple bond data view**. It is separate
from the complete bond details page used for recommendations.

## 5. Recommendations

After the user submits the recommendation form and is authenticated,
Vestra processes the requirements and displays up to two suitable bond
recommendations, based on the recommendation logic.

### Recommendation cards and order

-   Display the recommended bonds in descending order of relevance.
-   The best-matching bond appears first.
-   Show the bond's basic information.
-   Explain why it matches the user's requirements.
-   Include advantages, disadvantages, and risk information.

The exact risk presentation (risk label only or risk label with an
explanation) is **pending team discussion**.

A recommendation or probability score must not be presented as a
guarantee of profit, safety, or future performance. Any risk or
suitability explanation should be based on defined and supportable
factors.

### Edit requirements

On the recommendation results page, users can:

-   Increase or decrease the investment amount.
-   Change their selected filters.
-   Click **Update Recommendations** to request refreshed results.

Recommendations do not refresh automatically while the user is editing
the fields.

### No suitable bonds found

If no bonds match the user's current requirements, display:

> No suitable bonds found for your current requirements. Try changing
> your investment amount or filters.

Also show a small set of top available government-bond suggestions.
Clearly label these as alternative suggestions, not as matches to the
original requirements. Users can open a suggested bond if interested.

## 6. Complete bond details from Recommendations

Clicking a recommended bond opens its **complete Bond Details page**.

The page is intended to help a beginner understand the bond and the
recommendation. It includes:

-   Complete available bond information.
-   Why Vestra recommended the bond.
-   Advantages and disadvantages.
-   Risk information.
-   Relevant interest-payment and maturity information.
-   Official investment platform link.
-   Instructions explaining how the user can proceed to invest through
    the official platform.

The details and investment instructions must be based on reliable,
current information. Vestra should guide and educate users rather than
guarantee returns or make the investment decision for them.

## 7. About page

The About page contains:

1.  What are government bonds?
2.  What is Vestra?
3.  How does Vestra help users?

## 8. Profile and logout

When a logged-in user opens Profile, show basic account information and
a **Log Out** button.

-   Clicking Log Out ends the user's authenticated session.
-   The user must log in again to access personalised features.

## 9. Team discussion items

These are not final Version 1 decisions:

1.  **Risk presentation:** Should a bond show only a Low / Moderate /
    High risk label, or should the label also include an explanation of
    why the bond has that risk level?
2.  **Saved Bonds / Wishlist:** Should users be able to star bonds and
    save them to their profile?

## 10. Possible later-version additions

The following ideas are intentionally outside the current Version 1
scope and can be revisited after the first version is working:

-   **Dashboard:** Add a dashboard to the Home experience and improve
    the layout of the main screen.
-   **Bond comparison:** Allow users to compare recommended bonds side
    by side and explain the trade-offs.
-   **Save/download comparison:** Let users save or download a bond
    comparison for later review.
-   **More detailed investment guidance:** Expand the investment journey
    with more detailed registration and platform walkthroughs, if not
    fully covered in the initial release.
-   **Richer no-result suggestions:** Add suggestions more closely
    related to the user's original search when no Search result is
    found.
-   **Saved Bonds / Wishlist:** If the team approves the idea, allow
    users to star bonds and revisit them from their profile.

These are future-scope suggestions, not commitments for Version 1. The
team can prioritise them based on feedback, available data, and
development time.

## 11. High-level user journeys

### Get recommendations

Home → Enter amount and filters → Get Recommendations → Login modal (if
not logged in) → Authentication → Recommendation results → Select a bond
→ Complete Bond Details → Official investment platform.

### Search for a bond

Search → Enter bond name or issue/tender identifier and/or choose
category → Search results → View Details → Login modal (if not logged
in) → Authentication → Simple bond data view.

### Account

Profile → Account information → Log Out.

------------------------------------------------------------------------

**Implementation note:** This document describes the agreed frontend
flow, not the final API contract or database schema. Frontend/backend
integration details should be agreed with the teammate responsible for
the backend and database.
