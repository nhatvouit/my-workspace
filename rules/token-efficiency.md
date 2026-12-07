# ADVANCED TOKEN EFFICIENCY (PROMPT CACHING & MONOREPO)
- **Prompt Caching Prefix Stability:** Keep static system rules, tool schemas, and loaded rule files immutable at the prefix of the session. Never reorder earlier context; append dynamic findings strictly at the end.
- **Parallel Tool Batching:** Batch independent read, grep, and directory inspection calls in a single turn instead of sequential single-file hops.
- **Monorepo Scoping:** Constrain searches to the owning package/service directory first; inspect public interfaces/types before reading internal implementations.
- **Working Memory Compression:** After finishing a multi-file investigation, distill findings into <= 120 words (`file:line` + key takeaway) and avoid re-reading unchanged files within the same session.
