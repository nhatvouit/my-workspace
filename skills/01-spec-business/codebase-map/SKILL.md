---
name: codebase-map
description: Map an existing brownfield codebase (architecture, entrypoints, core workflows, auth boundaries, shared utilities, and known bug hotspots) into a compact docs/codebase-map.md before developing new features.
---

# Codebase Mapping & Brownfield Onboarding Workflow

Execute strictly in order. Stay read-only on application source code; only create or update `docs/codebase-map.md` (and `docs/known-bugs.md` from template if missing). Use plain ASCII tags (`[INFO]`, `[WARN]`, `[WAIT]`, `[OK]`) only; never output emojis or icons.

1. **Scope & Stack Detection (Parallel, Low-Token):**
   - Inspect top-level directory layout and manifest files (`package.json`, `pom.xml`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `*.csproj`, `README.md`, `AGENTS.md`).
   - Check if `docs/codebase-map.md` or `docs/known-bugs.md` already exists so you update incrementally instead of rescanning blindly.
   - Lazy-load ONLY the matching language rule in `~/.gemini/workspace/rules/languages/`.

2. **Trace Entrypoints, Workflows & Boundaries (Targeted Search Only):**
   - Locate main entrypoints (routes, controllers, API handlers, background jobs, UI pages) using directory listings and symbol search; never dump files > 300 lines blindly.
   - Trace 1-3 core business flows end-to-end: `Entrypoint -> Auth/Validation Guard -> Service/Domain Logic -> DB/Storage/External API` with exact `file:line` pointers.
   - Identify existing reusable abstractions (auth middlewares, role guards, encryption helpers, API clients, shared DTOs, UI primitives) to enforce anti-duplication in future work.

3. **Security, Data & Bug Hotspot Scan:**
   - Map `admin` vs. `user` route boundaries, ownership checks, and where sensitive data/PII is read or persisted.
   - Grep `docs/known-bugs.md` (if present) and `~/.gemini/workspace/rules/pitfalls.md` for recurring risks matching the project's stack.

4. **Write Compact `docs/codebase-map.md` (under 250 lines):**
   - Include strictly 6 concise sections:
     1. **Stack & Commands:** Runtime, framework, build/lint/test/dev commands.
     2. **Module Map:** Top-level folders and single-sentence responsibility per module.
     3. **Core Workflows:** Compact text flows (`A -> B -> C`) with `file:line` references.
     4. **Auth & Data Boundaries:** `admin`/`user` guards, DB schema/ORM locations, external integrations.
     5. **Shared Utilities (Reuse First):** Exact paths of auth, validation, error, and UI helpers.
     6. **Known Hotspots & Guardrails:** Link to `docs/known-bugs.md` and critical invariants not to break.

5. **Hand Off to Feature or Debug Flow:**
   - Report `[OK] Da cap nhat docs/codebase-map.md` with a 4-bullet summary (stack, core flows, reusable helpers, top risk).
   - End strictly with:
     > [WAIT] Ban muon dung `/spec-first` cho tinh nang moi hay `/root-cause` de dieu tra loi tren codebase nay?
