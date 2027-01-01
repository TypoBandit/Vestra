# Frontend Framework Choice

## Criteria reviewed

- Team familiarity
- Forms and reusable components
- Integration with the FastAPI backend
- Deployment

## Decision

**Choose React for Version 1.**

One teammate has prior React experience, which gives the team a familiar starting point. React components can be reused for Vestra’s forms, navigation, recommendation cards, and bond screens. The frontend can communicate with FastAPI through HTTP requests and JSON; no special React-to-FastAPI integration is needed. The production frontend can be built as static files for deployment.

The team can revisit this choice if development experience shows a problem.