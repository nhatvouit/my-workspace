---
name: pr-review
description: Strict Senior Engineer review of staged/unstaged git changes covering admin/user authz, sensitive data encryption, data consistency, anti-duplication, and regression tests.
---

# Pre-PR Code Review Workflow

Use plain ASCII tags only (`[CRITICAL]`, `[WARN]`, `[NIT]`, `[BLOCKED]`, `[PASS]`); never output emojis or icons.

1. **Inspect Changes:** Run `git diff` (and `git diff --cached` if staged). Review ONLY changed/added lines and their immediate callers; never dump full unrelated files.

2. **Lazy-Load Context Rules:**
   - Read the matching language rule in `~/.gemini/workspace/rules/languages/`.
   - Read `~/.gemini/workspace/rules/security-auth-data.md` if changes touch routes, auth, roles, user/admin handlers, PII, payments, or state mutations.
   - Read `~/.gemini/workspace/rules/database-sql.md` if SQL, ORM models, or migrations changed.
   - Read `~/.gemini/workspace/rules/testing-playwright.md` if unit or Playwright E2E/API tests changed.
   - Read `~/.gemini/workspace/rules/git-workflow.md` if preparing commit messages or release tags.

3. **Audit Checklist (Report Actual Defects Only):**
   - **Admin/User Authorization (`[CRITICAL]`):**
     - Missing server-side auth/role check (deny-by-default violated).
     - `admin` and `user` routes, middlewares, or privileged service methods mixed/reused without explicit scope guards.
     - Missing object-level ownership check (`resource.ownerId == actor.id` or admin role) exposing IDOR/BOLA.
     - Missing immutable audit log on admin mutations or sensitive exports.
   - **Sensitive Data & Encryption (`[CRITICAL]`):**
     - Plaintext storage of passwords (must use `Argon2id`/`bcrypt` >= 12), tokens/API keys (must hash with `SHA-256`/`HMAC`), or app secrets/user PII (must encrypt at rest with `AES-256-GCM`/KMS).
     - Sensitive fields, hashes, or tokens leaking in API responses (missing allowlist DTO), logs, or error messages.
   - **Data Consistency & Performance:**
     - Missing `Idempotency-Key` on write/payment endpoints, cache updated before DB commit, N+1 queries, or unindexed lookups.
   - **Clean Code & Anti-Duplication:**
     - Duplicated helper/business logic already existing in the codebase, dead code, unused imports, or overlapping conditional branches.
   - **Testing & Verification:**
     - Bug fixes without a regression test, or new auth/protected endpoints lacking negative tests proving `user` gets `403`/`404` on `admin` or cross-user resources.
     - Flaky Playwright tests using `waitForTimeout()`, brittle XPath/CSS selectors, or shared mutable test state.

4. **Output Format:**
   - Group findings strictly under `[CRITICAL]` (merge blocker), `[WARN]`, and `[NIT]`.
   - Format each item as: `- file:line - [Defect] | Fix: [1-line concrete fix]`.
   - End with a verdict: `[BLOCKED] Fix all [CRITICAL] items before merge.` or `[PASS] LGTM - Khong phat hien loi phan quyen, ma hoa hoac logic nghiem trong.`
