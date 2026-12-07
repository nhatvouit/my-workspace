# SECURITY, AUTHORIZATION & DATA CONSISTENCY RULES

## 1. ACCESS CONTROL (ADMIN VS. USER)
- **Deny-by-Default:** Enforce authentication and authorization strictly on the server for every endpoint and service method; never trust client-side role flags or hidden UI controls.
- **Role Separation (RBAC/ABAC):** Isolate `admin` and `user` routes, middlewares, and permission scopes explicitly. Never reuse a privileged admin service method directly in a user-facing handler.
- **Object-Level Authorization (Anti-IDOR/BOLA):** On every read/write, verify ownership (`resource.ownerId == actor.id`) or explicit admin permission before returning or mutating data.
- **Admin Audit Trail:** Write immutable audit logs (`actorId`, `role`, `action`, `targetId`, `timestamp`) for every admin mutation, role change, or sensitive export.

## 2. SENSITIVE DATA, ENCRYPTION & INJECTION DEFENSE
- **Encryption At-Rest & In-Transit:** Encrypt sensitive application secrets and user PII (national ID, phone, email, tokens, payment metadata) at rest with authenticated encryption (`AES-256-GCM`, KMS-managed keys) and enforce TLS 1.2+ in transit.
- **Irreversible Hashing:** Hash user passwords with `Argon2id` or `bcrypt` (cost >= 12); hash API keys and refresh tokens with `SHA-256`/`HMAC` before storage. Never store plaintext secrets or commit `.env`/key files.
- **Zero Leakage (Responses & Logs):** Use explicit allowlist DTOs/projections so password hashes, tokens, or internal flags never leak in API responses. Mask or strip all PII and credentials from logs, metrics, and error messages.
- **Injection & Abuse Prevention:** Use strictly parameterized queries (anti-SQLi), contextual output encoding (anti-XSS), URL/path allowlists (anti-SSRF/path traversal), and rate limiting on auth, password-reset, and admin endpoints.

## 3. APPLICATION DATA CONSISTENCY
- **Single Source of Truth:** Keep one authoritative owner per domain entity; never duplicate mutable business logic or state across layers without an explicit sync contract.
- **Idempotency:** Require an `Idempotency-Key` on non-idempotent write endpoints (orders, payments, webhooks) to prevent duplicate records on network retries.
- **Atomic Sync & Cache Discipline:** Pair DB writes with event publishing via the transactional outbox pattern. Invalidate or update cache entries only after the DB transaction commits.
- **Boundary Invariants:** Validate input types, state transitions, and business invariants strictly at service boundaries before persisting.

## 4. MANDATORY SECURITY VERIFICATION
- Add negative tests proving a `user` token receives `403`/`404` on `admin` routes and on another user's records, and confirm sensitive fields are encrypted in storage and omitted from responses/logs.
