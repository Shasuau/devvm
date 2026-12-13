---
paths:
  - "**/*.test.*"
  - "**/*.spec.*"
  - "**/test/**"
  - "**/tests/**"
  - "**/vitest.config.*"
---

# Tests

- Tests live next to the code they test (`foo.ts` and `foo.test.ts`). Slow tests (processes,
  browsers, Docker, real databases) are marked as slow (e.g. `*.slow.test.ts`) and run in CI.
- While iterating, run the single test file you are working on, then the project's fast suite
  before opening a PR.
- Tests check behaviour, not wording: never assert on prose, docs text or status lines.
- A flaky test is a bug: fix the cause (fixed clocks, waiting for the real condition), never add
  retries or sleeps to hide it.
