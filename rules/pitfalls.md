# GLOBAL RECURRING PITFALLS (CROSS-PROJECT BUG MEMORY)

Store ONLY recurring engineering bug patterns that apply across multiple projects (<= 5 lines per entry). Project-specific business/module bugs belong strictly in that project's `docs/known-bugs.md`.

## [TOOLING]
- **PIT-001 | Windows Store Python Alias Stub:**
  - *Symptom:* `command -v python3` / `Get-Command python3` succeeds on Windows, then fails at runtime (`WindowsApps\python3.exe` stub).
  - *Rule:* Always verify `python3 --version` (exit code `0`) before invoking Python in scripts/hooks; fall back to `python`, `py`, `perl`, or PowerShell.

## [AUTH]
- **PIT-002 | Admin/User Handler Reuse & Missing Ownership Check (IDOR):**
  - *Symptom:* User-facing endpoint calls a shared service method built for `admin`, bypassing `resource.ownerId == actor.id` or exposing extra fields.
  - *Rule:* Enforce deny-by-default role middleware, separate `admin`/`user` service methods, and add negative `403`/`404` tests on every protected route.

## [DATA]
- **PIT-003 | Cache Invalidation Before DB Commit & Missing Idempotency:**
  - *Symptom:* Cache refreshes stale pre-commit data or network retries create duplicate orders/records.
  - *Rule:* Invalidate cache strictly post-commit (or via transactional outbox) and require `Idempotency-Key` on non-idempotent writes.

## [UI]
- **PIT-004 | SSR/CSR Hydration Mismatch & Unchecked Role UI:**
  - *Symptom:* React/Next.js hydration errors from `window`, `localStorage`, `Date.now()`, or `Math.random()` during initial render.
  - *Rule:* Defer client-only values to `useEffect`/client boundaries; never treat hidden UI buttons as authorization.
