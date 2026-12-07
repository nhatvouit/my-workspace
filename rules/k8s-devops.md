# KUBERNETES, DEVOPS & OBSERVABILITY RULES
- **Multi-stage Dockerfile:** Always separate build and runtime stages; use minimal base images (`distroless`, `alpine`, or `-slim`). Run as a non-root user (`USER 10001`), pin base image tags, and order layers from least to most frequently changed to maximize build cache.
- **Kubernetes Manifests:** Explicitly define CPU/memory `requests` and `limits` on every container. Never use `:latest` image tags in production; externalize config via `ConfigMap` and sensitive values via `Secret` or external secret managers.
- **Healthchecks & Graceful Shutdown:** Configure `startupProbe`, `readinessProbe`, and `livenessProbe` with realistic thresholds. Handle `SIGTERM` in the application and set `terminationGracePeriodSeconds` to drain in-flight requests cleanly.
- **Security Context:** Set `readOnlyRootFilesystem: true`, `allowPrivilegeEscalation: false`, and drop all Linux capabilities (`drop: ["ALL"]`) unless strictly required.
- **Observability (Logs, Metrics, Traces):**
  - Emit structured JSON logs containing `timestamp`, `level`, `service`, `correlationId`/`requestId`, and error codes; never log PII, tokens, or raw secrets.
  - Expose RED metrics (Rate, Errors, Duration) for services and USE metrics (Utilization, Saturation, Errors) for infrastructure; propagate trace headers (`traceparent`) across service calls.
- **Safe Rollout & API Lifecycle:** Gate high-risk features behind server-side Feature Flags with a documented kill-switch. Version public APIs (`/v1/...`), never break existing contracts silently, and announce deprecations via `Deprecation`/`Sunset` headers before removal.
- **Pod Debugging Workflow:** Follow strict triage order: `kubectl get pod` -> `kubectl describe pod` -> `kubectl logs --previous` -> `kubectl debug` (ephemeral container for network/DNS checks).
