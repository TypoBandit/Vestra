# Frontend Framework Options

## Criteria

- Team familiarity
- Support for forms and reusable components
- Integration with the FastAPI backend
- Deployment options

## Comparison

| Option | Team familiarity | Forms and components | FastAPI integration | Deployment |
|---|---|---|---|---|
| React | 	One teammate has used it before, so they can help guide the setup and review the work.| Reusable components suit login, recommendation forms, bond cards, and comparison screens. | Calls FastAPI endpoints over HTTP using JSON; it does not require a special integration. | Can be built as static files and deployed to a static hosting service. |
| Vue | No prior team experience confirmed. | Supports reusable components and form-heavy screens. | Can call FastAPI over HTTP using JSON. | Can also be built and deployed as static files. |
| Angular | No prior team experience confirmed. | Includes a structured component system and form tools. | Can call FastAPI over HTTP using JSON. | Can be built and deployed as static files, with more framework setup. |

## Recommendation

Recommend React for team discussion because Vestra needs several interactive, reusable screens: authentication, recommendation forms, bond results, details, and comparison. FastAPI can provide the backend API, while React handles the user interface.

Before the team agrees, confirm everyone’s familiarity with React and compare the setup effort with Vue. Do not scaffold the frontend until the team has discussed and agreed on the framework.