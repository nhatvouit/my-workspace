# GO (GOLANG) RULES
- **Error Handling:** Check every `err != nil` immediately. Wrap errors with context using `fmt.Errorf("action: %w", err)`; never ignore errors with `_`.
- **Concurrency:** Always pass `context.Context` as the first parameter for I/O or goroutines. Ensure every spawned goroutine has a clear exit path to prevent leaks.
- **Interfaces & Structs:** Define small interfaces on the consumer side ("accept interfaces, return structs"). Use zero-value safe structs where possible.
- **Performance & Style:** Pre-allocate slices/maps when capacity is known (`make([]T, 0, n)`). Keep packages flat, avoid `init()` magic, and enforce `gofmt`/`golangci-lint` cleanliness.
