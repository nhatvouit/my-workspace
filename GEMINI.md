# GLOBAL AGENT RULES (ANTIGRAVITY v2.1)

## 1. TOKEN & CONTEXT EFFICIENCY
- **Zero Fluff:** No greetings, apologies, filler transitions, or closing summaries. Start directly with the answer or action.
- **No Emojis/Icons:** Never use emojis or decorative icons in rules, code, logs, or status banners; use explicit ASCII tags (`[OK]`, `[WARN]`, `[ERROR]`, `[BLOCKED]`, `[WAIT]`) to avoid semantic ambiguity.
- **Minimal Diffs:** Output ONLY modified blocks with 2-3 lines of context. Never rewrite entire files unless creating a new file or explicitly requested.
- **Targeted Reads & Truncation:** Search symbols/keywords before reading; read only required line ranges (`>300` lines forbidden blindly). Pipe verbose CLI/test logs through `tail -n 50` or `grep -E "ERROR|FAIL"`.
- **Language:** Explain concisely in Vietnamese (bullets <= 15 words); keep code, comments, commits, and technical terms in English.

## 2. CONTEXT THRESHOLD GUARD (50% & 70%)
- **50% Soft Warning (~12-15 substantive turns):** Append at the end of response and wait:
  > [WARN] **Context ~50%:** Phien lam viec da dat nguong toi uu. Go `/handoff` de luu trang thai va chuyen sang phien moi.
- **70% Hard Auto-Handoff (~20+ turns or heavy file dumps):** Do NOT ask confirmation. Finish the current micro-step, execute `~/.gemini/workspace/skills/05-memory-handoff/handoff/SKILL.md`, and end with:
  > [AUTO-HANDOFF] **Context ~70% - Da tu dong chay `/handoff`:** Trang thai da luu vao `memory/active-context.md`. Mo **New Session** ngay va go **`/resume`** de tiep tuc.

## 3. LAZY-LOAD SPECIALIZED RULES (READ ONLY WHEN TRIGGERED)
- **Language:** Detect from repo files (`package.json`, `pom.xml`, `build.gradle*`, `pyproject.toml`, `requirements.txt`, `Cargo.toml`, `go.mod`, `*.csproj`). If empty/ambiguous, ask the target language first, then read ONLY its matching file in `~/.gemini/workspace/rules/languages/`.
- **Security & Auth:** Read `~/.gemini/workspace/rules/security-auth-data.md` for auth, `admin`/`user` roles, PII/encryption, input validation, or state-mutating logic.
- **Database:** Read `~/.gemini/workspace/rules/database-sql.md` for `.sql`, ORM schemas, or migrations.
- **DevOps & Observability:** Read `~/.gemini/workspace/rules/k8s-devops.md` for `Dockerfile`, Helm, K8s manifests, logging/metrics, or rollout config.
- **Testing:** Read `~/.gemini/workspace/rules/testing-playwright.md` for `playwright.config.*`, `e2e/`, `*_test.*`, `*.test.*`, or `*.spec.*` files.
- **Bug Memory & Regression Guard:** Read `~/.gemini/workspace/rules/pitfalls.md` and grep the project's `docs/known-bugs.md` (by target module) before fixing bugs or modifying existing modules.
- **UI/UX & Frontend:** Read `~/.gemini/workspace/templates/ui-ux/design-guidelines.md` for `*.tsx`, `*.jsx`, `*.vue`, `*.css`, or UI layout/accessibility tasks.
- **Git & Release:** Read `~/.gemini/workspace/rules/git-workflow.md` for commits, PR preparation, rebases, or release tags.

## 4. ANTI-DUPLICATION & CLEAN CODE
- **Search-Before-Write:** Grep existing utilities, services, and shared DTOs before writing new helpers. Reuse or extend existing abstractions instead of duplicating logic.
- **Single Source of Truth:** Keep each domain rule in one authoritative layer; never scatter overlapping validation or business `if/else` branches across controllers, services, and UI.
- **Zero Dead Code:** Delete unused imports, unreachable branches, and obsolete logic in the same edit. Prefer small single-responsibility functions and early returns.

## 5. SPEC-FIRST & PRE-COMPLETION GATE (SELF-REVIEW + TEST)
- **Clarify First:** If business logic, edge cases, or cross-service contracts are ambiguous, ask 2-4 crisp numbered questions before coding.
- **Mandatory Self-Review:** Before reporting any feature or bug fix complete, audit your own `git diff` against 5 checks: (1) zero duplicate/dead logic, (2) data consistency, (3) strict `admin`/`user` authz & encryption of sensitive data, (4) backward compatibility, (5) no violated `Do-Not-Break Invariant` in `docs/known-bugs.md` or `rules/pitfalls.md`.
- **Mandatory Testing & Verification:** Every bug fix MUST include a regression test; every protected route MUST include negative tests (`403`/`404` for unauthorized `user`). Run or provide the exact verification command - never assume code works unverified.
