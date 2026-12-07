# C# (.NET) RULES
- **Modern C# & Null Safety:** Enable nullable reference types (`#nullable enable`). Prefer `record` for DTOs, primary constructors, pattern matching, and `is null` / `is not null`.
- **Async & Cancellation:** Suffix async methods with `Async`, propagate `CancellationToken` down all I/O calls, and never block async code with `.Result` or `.Wait()`.
- **Resource & DI Management:** Dispose unmanaged resources via `using` declarations. Use constructor dependency injection and register services with accurate lifetimes (`Scoped` vs `Singleton`).
- **Performance & LINQ:** Use `AsNoTracking()` for read-only EF Core queries, avoid N+1 queries, and prefer `Span<T>` / `ReadOnlySpan<T>` on hot paths.
