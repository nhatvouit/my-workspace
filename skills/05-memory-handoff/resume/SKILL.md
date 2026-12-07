---
name: resume
description: Load active-context.md at the start of a fresh session, automatically reload active language and specialized rules, and resume execution cleanly.
---

# Session Resume Workflow

Execute strictly in order. Use ASCII tags only (`[INFO]`, `[WARN]`, `[WAIT]`, `[OK]`); never output emojis or icons.

1. **Read Saved State:**
   - Read `~/.gemini/workspace/memory/active-context.md`. If missing or empty, report `[WARN] Khong tim thay memory/active-context.md` and ask the user for the current task.

2. **Reload Active Rules (Mandatory):**
   - Read EVERY rule file listed under `Active Language & Loaded Rules` in `active-context.md` (resolving relative paths under `~/.gemini/workspace/`, e.g., `rules/languages/*.md`, `rules/security-auth-data.md`, `rules/database-sql.md`) immediately so session invariants are never dropped across resets.

3. **Verify Workspace Alignment:**
   - If inside a git repository, run `git status -s` to confirm local uncommitted files match `Modified Files`. Flag any mismatch with `[WARN]`.

4. **Brief Orientation (under 120 words):**
   - Output 4 concise bullet points:
     - **Goal:** [1-line objective]
     - **Reloaded Rules:** [List of reloaded rule filenames]
     - **Verification Status:** [Passed or pending tests]
     - **Exact Next Action:** [Concrete next step]
   - End strictly with:
     > [WAIT] Tiep tuc thuc hien buoc tiep theo ngay bay gio chu?
   - (If the next action is a safe read-only check explicitly flagged ready, proceed directly after outputting the brief orientation.)
