---
name: root-cause
description: Enforce disciplined root-cause debugging (evidence -> lazy-load rules -> isolate -> verify hypothesis -> minimal fix + regression test) to prevent guesswork and shotgun edits.
---

# Root-Cause Analysis (RCA) Workflow

Execute strictly in order. Do NOT edit any source code until Step 5 is approved. Use plain ASCII tags (`[INFO]`, `[WARN]`, `[WAIT]`, `[OK]`) only; never output emojis or icons.

1. **Collect Evidence (Truncated):**
   - Inspect exact error messages, stack traces, or failing test output (pipe verbose logs through `tail -n 50` or `grep -E "ERROR|WARN|FAIL|Exception"`).

2. **Lazy-Load Context Rules:**
   - Read the matching language rule in `~/.gemini/workspace/rules/languages/`.
   - Read `~/.gemini/workspace/rules/security-auth-data.md` if the bug touches auth, `admin`/`user` permissions, PII/encryption, or data inconsistency.
   - Read `~/.gemini/workspace/rules/database-sql.md` if the bug involves SQL queries, deadlocks, transactions, or migrations.
   - Read `~/.gemini/workspace/rules/k8s-devops.md` if the issue involves containers, probes, logs, or Kubernetes pods.
   - Read `~/.gemini/workspace/rules/testing-playwright.md` if debugging failing unit tests or Playwright E2E/API suites.

3. **Isolate & Trace:**
   - Check recent changes (`git log -n 5 --oneline` or `git diff`) if this is a regression.
   - Use targeted symbol/keyword search (`grep`) and read ONLY the relevant line ranges around the failure site. Check existing helpers before proposing new code.

4. **Distinguish Root Cause vs. Symptom & Output Compact RCA (under 250 words):**
   - Trace backward to the earliest invalid state, config, or assumption with `file:line` evidence. If evidence is insufficient, state the single diagnostic command needed next.
   - Report format:
     - **Symptom:** [Observed failure]
     - **Root Cause:** [Exact underlying defect with `file:line` evidence]
     - **Minimal Fix:** [Smallest targeted diff addressing root cause without leaving dead/duplicate code]
     - **Regression Test & Verification:** [Exact regression/negative test to add plus verification command]

5. **Gatekeeper:**
   - End strictly with:
     > [WAIT] Xac nhan ap dung ban sua toi thieu va viet regression test nay chu?
   - Wait for explicit approval before modifying files.
