# IMPACT ANALYSIS: [Task / Change Title]

## 1. Blast Radius (Affected Components)
- **Modified Modules / Services:** [`service-a`, `package/module`]
- **Upstream Callers (Who calls this?):** [API consumers, cron jobs, UI views]
- **Downstream Dependencies (What does this call?):** [DBs, caches, message brokers, 3rd-party APIs]

## 2. Security, Auth & Data Protection Impact
- **Permission Regression Check (`admin` vs. `user`):** [Confirm no privilege escalation, no shared admin/user bypass, and intact ownership checks]
- **Encryption & Key Rotation Impact:** [Affected encrypted columns, KMS keys, password/token hashing, or "None"]
- **Audit Log & Zero-Leak Check:** [Required admin audit events and verification that new fields do not leak PII into responses or logs]

## 3. Backward Compatibility & Data Consistency
- **Breaking Changes:** [Yes/No - detail removed/renamed fields, API version impact, or behavior shifts]
- **Schema / Migration Safety:** [Zero-downtime expand-and-contract plan, concurrent index creation, reversible down script]
- **Cache & Event Sync:** [Post-commit cache invalidation keys, outbox/idempotency impact, or "None"]
- **Feature Flag / Rollout:** [Toggle key and kill-switch strategy, or "None"]
- **Regression Guardrails (`docs/known-bugs.md` & `rules/pitfalls.md`):** [List matching `BUG-*` / `PIT-*` invariants for touched modules, or "None found"]

## 4. Risk Matrix & Mitigation
| Risk / Failure Mode | Severity | Mitigation / Rollback Plan |
| :--- | :--- | :--- |
| [e.g., Role guard bypassed on new route] | Critical | [Enforce server-side middleware + negative 403/404 test] |
| [e.g., Stale cache after partial failure] | High | [Wrap DB write in transaction + invalidate cache post-commit] |

## 5. Execution & Verification Order
1. [Step 1: Zero-downtime DB migration / contract update]
2. [Step 2: Core implementation reusing existing helpers + negative/regression tests]
3. [Step 3: Self-review diff + exact smoke/verification commands]
