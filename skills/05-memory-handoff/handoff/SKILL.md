---
name: handoff
description: Compress current session progress, active rules, architectural decisions, verification status, and pending tasks into active-context.md at 50% (manual) or 70% (auto).
---

# Session Handoff Workflow

Execute strictly in order without verbose commentary. Use ASCII tags only (`[OK]`, `[INFO]`, `[AUTO-HANDOFF]`); never output emojis or icons.

1. **Archive Previous State (If Exists):**
   - Check if `~/.gemini/workspace/memory/active-context.md` exists and belongs to a different or completed task.
   - If so, copy it to `~/.gemini/workspace/memory/archive/YYYY-MM-DD-<short-slug>.md`.

2. **Synthesize Current Session (under 420 tokens max):**
   Overwrite `~/.gemini/workspace/memory/active-context.md` using this exact compact template:

   ```markdown
   # ACTIVE SESSION CONTEXT
   - **Updated:** YYYY-MM-DD HH:MM
   - **Trigger:** [Manual /handoff | Auto-Handoff at 70% Context]
   - **Goal:** [1-sentence objective of current task/feature]
   - **Active Language & Loaded Rules:**
     - Language: [e.g., Python / TypeScript / Java / None]
     - Rules to Reload: [Exact file paths under ~/.gemini/workspace/rules/, e.g., rules/languages/python.md, rules/security-auth-data.md, rules/database-sql.md]
   - **Completed:**
     - [File/Component changed]: [What was done & key architectural/security decision]
   - **In-Progress / Interrupted State:**
     - [Exact state if interrupted mid-task at 70%; write "Clean breakpoint" if finished]
   - **Verification Status:**
     - [Self-review & tests run/passed, or "Pending: <exact test command>"]
   - **Open Issues / Blockers:**
     - [Unresolved bug, failing test, auth/encryption gap, or "None"]
   - **Modified Files:**
     - `path/to/file1`, `path/to/file2`
   - **Exact Next Action:**
     - [Concrete first command, file edit, or verification step for the next session]
   ```

3. **Confirm & Instruct Reset:**
   - If triggered manually (or at 50%), output:
     > [OK] **Da luu trang thai va danh sach rule dang nap vao `memory/active-context.md`.**
     > Hay mo **New Session** tren Antigravity va go **`/resume`** de tiep tuc voi context sach.
   - If auto-triggered at 70%, output the `[AUTO-HANDOFF]` alert banner defined in `GEMINI.md`.
