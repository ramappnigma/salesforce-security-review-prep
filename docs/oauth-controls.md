# OAuth controls for partner connected apps and external client apps

Required for partner apps in use by more than two customer production orgs. Compliance date: May 11, 2026.
Source: https://developer.salesforce.com/docs/platform/isvforce/guide/secure-code-ac-eca.html

1. PKCE: every authorization request sends a code challenge, the token request sends the code verifier.
2. Refresh token rotation: each refresh returns a new refresh token and the old one stops working.
3. Refresh token idle limit: a refresh token unused for 30 days is invalidated.
4. Refresh token IP allowlist: refresh requests only work from your listed IP ranges.

## The rotation race condition

If two workers refresh the same customer's token at the same time, one of them ends up holding a token that was just invalidated.

- Store the new refresh token on every refresh, before using the access token.
- Allow one refresh per customer org at a time (a lock keyed on the org id).
- For customers who use the app less than once a month, schedule a refresh before day 30.

Customers can see compliance: the Insights page in their Setup shows a red indicator next to an installed app that does not meet the requirements.
