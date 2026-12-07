# JAVA RULES
- **Immutability & Modern Java:** Prefer `record`, `final` fields, `List.of()`/`Set.of()`, and `Optional` for nullable return types (never pass `Optional` as parameters).
- **Concurrency & Memory:** Use `ExecutorService` or Virtual Threads (Java 21+) instead of raw `new Thread()`. Always close resources with `try-with-resources`.
- **Exception Handling:** Throw domain-specific unchecked exceptions; never swallow exceptions with empty `catch` blocks or `e.printStackTrace()`.
- **Architecture:** Keep Controllers thin, put business logic in Services, and use Constructor Injection over `@Autowired` field injection.
