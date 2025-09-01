# Permissions Model

- Directory `700` → only owner can read/write/enter.
- Files `600` → only owner can read/write.
- Ownership `user:group` → set to resource owner (here `devuser:devuser`).

> Rationale: private project with sensitive configs; no group/other access.