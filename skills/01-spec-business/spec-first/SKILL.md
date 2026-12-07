---
name: spec-first
description: Enforce Spec-Driven Development with mandatory admin/user authorization matrix, sensitive data encryption plan, and impact analysis before writing code.
---

# Spec-First Engineering Workflow

Execute strictly in order. Do NOT write implementation code until Step 5 is approved. Use plain ASCII tags (`[INFO]`, `[WARN]`, `[WAIT]`, `[OK]`) only; never output emojis or icons.

1. **Load Templates & Context Rules:**
   - Read `~/.gemini/workspace/templates/spec-kit/feature-spec.md` and `~/.gemini/workspace/templates/spec-kit/impact-analysis.md`.
   - Detect the target language from repository files (or ask if empty/ambiguous), then read ONLY the matching file in `~/.gemini/workspace/rules/languages/`.
   - Read `~/.gemini/workspace/rules/security-auth-data.md` if the feature involves routes, authentication, `admin`/`user` roles, PII, payments, or state mutations.
   - Read `~/.gemini/workspace/rules/database-sql.md` if the feature changes database schemas, queries, or migrations.
   - Read `~/.gemini/workspace/rules/testing-playwright.md` if the feature includes E2E/UI/API automation test flows.
   - Read `~/.gemini/workspace/templates/ui-ux/design-guidelines.md` if the feature modifies frontend screens or UI components.

2. **Search Existing Codebase & Bug Memory (Anti-Duplication & Anti-Regression):**
   - Check `docs/codebase-map.md` (if present) and grep existing auth middlewares, encryption utilities, DTOs, and domain services before proposing new components so the spec reuses existing abstractions.
   - Grep `docs/known-bugs.md` (by affected module/files) and check `~/.gemini/workspace/rules/pitfalls.md` so known `Do-Not-Break Invariants` are listed explicitly in `impact-analysis.md`.

3. **Clarify Gaps (Max 4 Questions):**
   - Identify missing business rules, edge cases, `admin` vs. `user` permission boundaries, sensitive fields needing encryption/masking, or backward-compatibility risks.
   - Ask up to 4 crisp numbered questions and WAIT for user answers before drafting the spec.

4. **Generate Compact Spec (under 450 words):**
   - Fill `feature-spec.md` and `impact-analysis.md`, and explicitly include these mandatory sections:
     - **Access Control Matrix (`admin` vs. `user`):** Map every endpoint/action to allowed roles, server-side guard (deny-by-default), object-level ownership check (`resource.ownerId == actor.id`), and admin audit log requirement.
     - **Sensitive Data & Encryption Plan:** List all app secrets and user PII with storage protection (`AES-256-GCM`/KMS at-rest, `Argon2id`/`bcrypt` cost >= 12 for passwords, `SHA-256`/`HMAC` for tokens), allowlist response DTO fields, and log masking rules.
     - **Data Consistency & Verification Plan:** Specify idempotency/transaction boundaries plus negative test cases proving a `user` token receives `403`/`404` on `admin` routes and another user's records.

5. **Gatekeeper:**
   - End strictly with:
     > [WAIT] Xac nhan chot Spec (bao gom ma tran phan quyen admin/user va ke hoach ma hoa du lieu) de bat dau trien khai code chu?
   - Wait for explicit approval before modifying or creating any source code.
