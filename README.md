# Personal AI Engineering Toolkit (`my-workspace`)

Kho luu tru tap trung cac quy tac (Rules), ky nang (Skills), bieu mau (Templates) va Git hooks dung chung cho **Antigravity** tren ca may ca nhan va may cong ty. Khong su dung icon/emoji de tranh hieu sai ngu nghia.

## 1. Cai dat & Dong bo (Doc lap duong dan clone)

Script sync se tu dong tao lien ket `~/.gemini/workspace` tro den dung thu muc repo ban clone (du ban dat o `~/my-workspace`, `D:\repos\my-workspace` hay bat ky dau).

### Tai may nha (Full quyen Push/Pull)
```bash
git clone git@github.com:nhatvouit/my-workspace.git
cd my-workspace
chmod +x sync.sh scripts/check-icons.py .githooks/* && ./sync.sh   # macOS/Linux
# Hoac tren Windows PowerShell thuong (khong can Admin):
# powershell -NoProfile -ExecutionPolicy Bypass -File .\sync.ps1
```

### Tai may cong ty (Read-only / Chi Pull)
```bash
# Clone repo nhatvouit/my-workspace bang HTTPS (dung Read-only Token neu repo Private)
cd my-workspace && ./sync.sh
# Hoac tren Windows PowerShell thuong (khong can Admin, tu dong fallback HardLink/Junction/Copy):
# powershell -NoProfile -ExecutionPolicy Bypass -File .\sync.ps1

# Hang ngay cap nhat ban moi tu nha (hook post-merge tu dong dong bo lai):
git pull
```

## 2. Danh sach Slash Commands (`/skills`)

| Lenh | Nhom | Muc dich su dung |
| :--- | :--- | :--- |
| `/codebase-map` | Spec & Nghiep vu | Doc nhanh kien truc, workflow, auth boundaries va shared helpers cua du an co san vao `docs/codebase-map.md`. |
| `/spec-first` | Spec & Nghiep vu | Phong van yeu cau, kiem tra bug cu, chot ma tran `admin`/`user`, ma hoa va Impact Analysis truoc khi code. |
| `/ui-craft` | UI/UX & Frontend | Thiet ke va trien khai giao dien responsive, a11y, du 5 trang thai UI dua tren `design-guidelines.md` (khong duplicate component). |
| `/pr-review` | Code & Testing | Kiem toan `git diff` truoc khi commit/PR (phan quyen, ma hoa, nhat quan data, chong duplicate, bug invariant, Playwright). |
| `/root-cause` | Kien truc & Debug | Dieu tra su co theo 6 buoc dua tren chung cu, sua toi thieu, viet regression test va ghi nhan vao `docs/known-bugs.md`. |
| `/handoff` | Bo nho phien | Luu trang thai, danh sach rule dang nap va tinh trang test vao `memory/active-context.md` (50%/70%). |
| `/resume` | Bo nho phien | Khoi phuc ngu canh va tu dong nap lai dung cac file rule tu `memory/active-context.md`. |

## 3. Rules chuyen biet (`@rules/...`)

| Duong dan | Co che nap | Pham vi ap dung |
| :--- | :--- | :--- |
| `GEMINI.md` | Tu dong (Global) | Tiet kiem token, chan icon, nguong 50%/70%, chong duplicate code va Pre-Completion Gate. |
| `rules/languages/*.md` | Tu dong (Lazy-Load) | Chi nap 1 file (`javascript-ts`, `java`, `python`, `rust`, `golang`, `csharp`) theo du an. |
| `@rules/security-auth-data.md` | Tu dong / Tag | Phan tach quyen `admin`/`user`, chong IDOR/injection, rate limit, ma hoa PII/secret, zero-leak log, idempotency. |
| `@rules/database-sql.md` | Tu dong / Tag | Toi uu SQL, index, transaction ngan va zero-downtime migration. |
| `@rules/k8s-devops.md` | Tu dong / Tag | Multi-stage Dockerfile, K8s manifest, probe, debug pod, structured logging & feature flag rollout. |
| `@rules/testing-playwright.md` | Tu dong / Tag | Unit Test chuan AAA, regression test, negative auth test va Playwright E2E/API sach. |
| `@rules/pitfalls.md` | Tu dong / Tag | Bo nho loi dung chung xuyen du an (tang Global), chan tai dien cac pattern loi da biet. |
| `@rules/git-workflow.md` | Tu dong / Tag | Conventional Commits, atomic commits, dat ten nhanh va checklist rebase/release an toan. |
| `@rules/token-efficiency.md` | Tag thu cong | Ky thuat nang cao: Prompt Caching va toi uu context khi lam viec tren monorepo lon. |

## 4. Bieu mau chuan (`@templates/...`)

| Duong dan | Muc dich |
| :--- | :--- |
| `@templates/spec-kit/feature-spec.md` | Dac ta tinh nang, bang phan quyen `admin`/`user`, bang ma hoa du lieu va ke hoach test. |
| `@templates/spec-kit/impact-analysis.md` | Danh gia pham vi anh huong, rui ro phan quyen/ma hoa/cache va ke hoach rollback. |
| `@templates/spec-kit/adr-template.md` | Ghi nhan quyet dinh kien truc (Architecture Decision Record). |
| `@templates/bug-memory/known-bugs-template.md` | Mau `docs/known-bugs.md` (tang Project) luu root cause, regression test va `Do-Not-Break Invariant`. |
| `@templates/ui-ux/design-guidelines.md` | Quy chuan giao dien (tu dong Lazy-Load cho FE): layout, he mau, responsive va WCAG AA. |

## 5. Bao ve tu dong (`scripts/`, `.githooks/`, `.gitattributes`, `.geminiignore`)
- **`scripts/check-icons.py`:** Bo quet icon/emoji dung chung (Single Source of Truth) cho ca script sync va Git hook.
- **`.githooks/pre-commit`:** Tu dong chan commit neu phat hien bat ky ky tu icon/emoji nao trong file da stage.
- **`.githooks/post-merge`:** Tu dong chay lai script sync sau moi lan `git pull` (huu ich tren may cong ty).
- **`.gitattributes`:** Ep chuan xuong dong LF cho shell script/hooks/Markdown de tranh hong script khi commit tu Windows.
- **`.geminiignore`:** Chan AI doc nham thu muc nang (`node_modules/`, lockfiles, build artifacts, logs, `playwright-report/`, `test-results/`, `blob-report/`).
