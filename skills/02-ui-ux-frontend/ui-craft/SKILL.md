---
name: ui-craft
description: Design and build clean, accessible, responsive frontend screens and components by auditing existing tokens/primitives, applying design-guidelines.md, and verifying all UI states without duplicating components.
---

# UI/UX Craft & Frontend Implementation Workflow

Execute strictly in order. Keep `~/.gemini/workspace/templates/ui-ux/design-guidelines.md` as the Single Source of Truth for visual/spacing/a11y standards. Use plain ASCII tags (`[INFO]`, `[WARN]`, `[WAIT]`, `[OK]`) only; never output emojis or icons.

1. **Load Standards & Audit Existing Design System:**
   - Read `~/.gemini/workspace/templates/ui-ux/design-guidelines.md` and `~/.gemini/workspace/rules/languages/javascript-ts.md` (if JS/TS project).
   - Inspect existing theme tokens (`globals.css`, Tailwind config, CSS variables), `design-brief.md` (if any), and reusable UI primitives (`components/ui/`, shared layouts) so you reuse existing components instead of creating duplicates.
   - Check `docs/known-bugs.md` (UI/hydration/layout entries) and `~/.gemini/workspace/rules/pitfalls.md` before modifying screens.

2. **Define Screen Blueprint (Compact, <= 200 words):**
   - Specify layout structure (mobile-first breakpoints), primary CTA hierarchy, and semantic tokens used (no raw hex values).
   - Explicitly list all 5 UI states: `default`, `hover/focus`, `loading`, `empty`, and `error`.
   - For role-gated screens (`admin` vs. `user`), define forbidden/access-denied UI fallback while confirming authorization is still enforced server-side.
   - If visual requirements, user flow, or copy are ambiguous, ask up to 3 crisp questions and wait before coding.

3. **Implement Clean, Accessible UI:**
   - Use semantic HTML (`<main>`, `<nav>`, `<button>`, `<label>`), visible `:focus-visible` states, keyboard navigation, and accessible names/labels compatible with Playwright locators (`getByRole`, `getByLabel`, `getByTestId`).
   - Avoid layout shifts, horizontal overflow on mobile (`<640px`), and SSR/CSR hydration mismatches (no unguarded `window`/`Date.now()` in initial render).

4. **Verify States & Visual Hygiene:**
   - Run the project's lint/typecheck/build command (and Playwright UI tests per `~/.gemini/workspace/rules/testing-playwright.md` when present).
   - Confirm zero dead CSS/unused imports, all 5 states handled, and negative role UI verified.
   - End with `[OK] UI verification summary` listing modified files and exact check commands run.
