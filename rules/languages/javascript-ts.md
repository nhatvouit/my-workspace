# JAVASCRIPT / TYPESCRIPT RULES
- **Strict Typing:** Prefer TypeScript with `strict: true`. Never use `any`; use `unknown` + type guards when type is uncertain.
- **Async & Errors:** Always use `async/await` with explicit `try/catch` at I/O boundaries. Never leave unhandled promise rejections.
- **Modern Syntax:** Use `const` by default, optional chaining (`?.`), nullish coalescing (`??`), and pure array methods (`map`, `filter`, `reduce`).
- **Performance:** Avoid blocking the event loop; clean up event listeners, timers, and subscriptions on component/service teardown.
