---
paths:
  - "**/package.json"
  - "**/pnpm-lock.yaml"
  - "**/pnpm-workspace.yaml"
  - "**/package-lock.json"
  - "**/requirements*.txt"
  - "**/pyproject.toml"
  - "**/Dockerfile"
  - "**/.github/workflows/*.yml"
---

# Dependencies

- Pin exact versions (no `^` or `~`). Docker images by digest, GitHub Actions by full commit SHA
  with a version comment.
- Only pick versions published at least 14 days ago. Never relax supply-chain settings
  (`minimumReleaseAge`, `minimumReleaseAgeExclude`, integrity checks) to make something install.
- Prefer the standard library or an existing dependency over adding a new one. Say why when you
  add one.
- Never fetch tools with one-off runners (`npx some-tool`, `curl | bash`) inside project code;
  use the pinned dependency.
