# GIT WORKFLOW & RELEASE RULES
- **Conventional Commits:** Format every commit as `<type>(<scope>): <imperative summary>` (`feat`, `fix`, `refactor`, `security`, `perf`, `test`, `docs`, `chore`). Never include emojis or vague messages like `update` or `fix bug`.
- **Atomic Commits:** Keep each commit focused on one logical change (do not mix unrelated refactors with bug fixes or feature work) so `git revert` and `git bisect` remain clean.
- **Branch Naming:** Use `<type>/<ticket-or-short-slug>` (e.g., `feat/admin-audit-log`, `fix/order-idempotency`). Never commit directly to `main`/`master` on shared repos.
- **Pre-Commit & Pre-PR Gate:** Run lint, unit/regression tests, and `/pr-review` before pushing. Never use `--no-verify` to bypass security or icon-blocker hooks.
- **Safe Rebase & Release:** Rebase only private local branches; never force-push shared branches (use `--force-with-lease` only on personal feature branches). Tag production releases with Semantic Versioning (`vMAJOR.MINOR.PATCH`) plus a concise changelog entry.
