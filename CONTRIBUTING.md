# Contributing to ARA 5217

Thank you for helping improve this metal recycling chronicler.

## Guidelines

- Keep the interface and documentation trilingual: English (EN), Portuguese (PT-BR) and Spanish (ES). When you add or change user-facing text, update all three languages.
- Keep it local-first: user data stays in the browser. Do not add trackers, accounts or server storage.
- Keep the Crystal core and the web interface in sync.
- Prefer small, focused changes with a clear commit message.

## Before opening a pull request

Run the test suites:

```sh
crystal spec
node tests/run.mjs
```

Both must pass. Describe what changed and how you tested it.
