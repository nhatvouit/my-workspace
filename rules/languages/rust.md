# RUST RULES
- **Ownership & Borrowing:** Prefer borrowing (`&T`, `&mut T`) over `.clone()` unless ownership transfer is explicitly required.
- **Error Handling:** Never use `.unwrap()` or `.expect()` in production paths. Propagate errors cleanly using `Result<T, E>`, `?` operator, `thiserror` (libs), or `anyhow` (apps).
- **Idiomatic Patterns:** Leverage pattern matching (`match`, `if let`), iterators over indexed loops, and `clippy`-clean code.
- **Safety:** Avoid `unsafe` blocks unless strictly justified and documented with safety invariants.
