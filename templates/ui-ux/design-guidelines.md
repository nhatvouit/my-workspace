# UI/UX DESIGN GUIDELINES (COMPACT)

## 1. Layout & Spacing
- **8pt Grid System:** Use multiples of `4px`/`8px` (`4, 8, 12, 16, 24, 32, 48`) for padding, margins, and gaps.
- **Visual Hierarchy:** One primary CTA per view; group related fields inside clear containers with consistent alignment and max readable line length (`60-75ch`).
- **Component States:** Design all 5 states explicitly: `default`, `hover/focus`, `loading` (skeleton/spinner), `empty` (clear guidance), and `error` (actionable message).

## 2. Color Palette & Semantic Tokens
- **Semantic Tokens Only:** Never hardcode raw hex values in components; map to tokens (`bg-surface`, `text-primary`, `text-muted`, `border-subtle`, `accent-primary`, `status-success`, `status-warn`, `status-danger`).
- **60-30-10 Rule:** 60% neutral surface, 30% secondary containers/borders, 10% primary brand accent. Reserve red strictly for destructive actions and errors.
- **Dark Mode Ready:** Define light/dark values via CSS variables so theme switching requires zero component rewrites.

## 3. Responsive Design (Mobile-First)
- **Breakpoints:** Base mobile (`<640px`), tablet (`>=768px`), desktop (`>=1024px`), wide (`>=1280px`).
- **Touch & Density:** Minimum `44x44px` touch targets on mobile; avoid horizontal page overflow; collapse multi-column tables into stacked cards or horizontally scrollable containers with sticky key columns.

## 4. Accessibility (WCAG 2.1 AA)
- **Contrast:** Text contrast `>= 4.5:1` (normal) and `>= 3:1` (large text/UI controls). Never rely on color alone to convey status; pair with explicit text labels (`[OK]`, `[WARN]`, `[ERROR]`).
- **Keyboard & Semantics:** Use native HTML elements (`<button>`, `<a>`, `<label>`, `<nav>`, `<main>`), visible `:focus-visible` rings, logical `Tab` order, and `aria-live` for dynamic alerts.
