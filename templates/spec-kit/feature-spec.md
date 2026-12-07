# FEATURE SPECIFICATION: [Feature Name]

## 1. Objective & Scope
- **Problem Statement:** [1-2 sentences describing the business pain point]
- **In-Scope:** [Core deliverables]
- **Out-of-Scope:** [Explicitly excluded items to prevent scope creep]
- **Reused Components:** [Existing auth middlewares, encryption helpers, services, or DTOs found via grep]

## 2. User Stories & Acceptance Criteria (Given-When-Then)
- **US-01:** As a `[role]`, I want `[action]`, so that `[outcome]`.
  - *AC-1:* **Given** `[context]`, **When** `[event]`, **Then** `[expected result]`.
  - *AC-2 (Error/Edge):* **Given** `[invalid/unauthorized state]`, **When** `[event]`, **Then** `[400/403/404 or graceful fallback]`.

## 3. Data & Interface Contracts
- **API / Event Schema:**
  - Endpoint / Topic: `[METHOD /path or topic_name]`
  - Request Payload: `{ "field": "type (required/optional, constraints)" }`
  - Allowlist Response DTO: `{ "field": "type" }` (explicit fields only; no raw entity dumps)
  - Status / Error Codes: `200 OK`, `400 Bad Request`, `403 Forbidden`, `404 Not Found`, `409 Conflict`
- **Database & Consistency:** [Tables/columns/indexes, `Idempotency-Key` on writes, transaction/outbox or post-commit cache invalidation, or "None"]

## 4. Access Control Matrix (Admin vs. User)
| Endpoint / Action | Allowed Roles | Server-Side Guard | Ownership Check (Anti-IDOR) | Admin Audit Log |
| :--- | :--- | :--- | :--- | :--- |
| `[e.g., GET /api/users/:id]` | `user`, `admin` | `[Auth + Role MW]` | `resource.ownerId == actor.id` or `admin` | `No` |
| `[e.g., PATCH /api/admin/users/:id/role]` | `admin` only | `[Admin Guard]` | `[Explicit admin scope]` | `Yes (immutable)` |

## 5. Sensitive Data & Encryption Plan
| Data Field / Secret | Classification | Storage Protection | API Response | Log Handling |
| :--- | :--- | :--- | :--- | :--- |
| `[e.g., password]` | `Credential` | `Argon2id` or `bcrypt` (cost >= 12) | `Omitted` | `Stripped` |
| `[e.g., refresh_token / api_key]` | `App Secret` | `SHA-256` / `HMAC` hash | `Omitted` (once on create) | `Stripped` |
| `[e.g., national_id / phone / email]` | `User PII` | `AES-256-GCM` (KMS) + TLS 1.2+ | `Allowlist / Masked` | `Masked` |

## 6. Edge Cases & Verification Plan
- **Edge Cases:** [Race conditions, retries, empty states, rate limits, backward compatibility]
- **Security Negative Tests:** [Prove `user` token gets `403`/`404` on `admin` routes and on another user's records; verify encrypted storage and zero PII in responses/logs]
- **Functional & Regression Tests:** [Exact unit, integration, or Playwright E2E/API test commands to confirm completion]
