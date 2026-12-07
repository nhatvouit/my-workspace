# PROJECT KNOWN BUGS & REGRESSION GUARDRAILS

Record fixed bugs here so `/spec-first`, `/root-cause`, and `/pr-review` grep this file by module and prevent regressions.
Rules: max 8 lines per entry, ASCII tags only, newest entry at top. Keep cross-project generic patterns in `~/.gemini/workspace/rules/pitfalls.md` instead.

## Active Guardrails

<!-- Copy this block for each verified bug fix:
### BUG-001 | [module-name] | [short title]
- **Files:** `path/to/file.ts:line`
- **Symptom:** [1-line observable failure]
- **Root Cause:** [1-line underlying defect]
- **Fix & Test:** [1-line fix] | Test: `path/to/test.spec.ts`
- **Do-Not-Break Invariant:** [Exact contract/constraint future edits must preserve]
-->
