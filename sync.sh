#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_DIR="$HOME/.gemini"
SKILLS_TARGET="$GEMINI_DIR/config/skills"
WORKSPACE_LINK="$GEMINI_DIR/workspace"

# 0. Kiem tra va chan file chua icon/emoji truoc khi sync (goi Single Source of Truth)
check_no_icons() {
  if command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1 && [[ -f "$WORKSPACE_DIR/scripts/check-icons.py" ]]; then
    python3 "$WORKSPACE_DIR/scripts/check-icons.py" --all "$WORKSPACE_DIR"
  elif command -v python >/dev/null 2>&1 && python --version >/dev/null 2>&1 && [[ -f "$WORKSPACE_DIR/scripts/check-icons.py" ]]; then
    python "$WORKSPACE_DIR/scripts/check-icons.py" --all "$WORKSPACE_DIR"
  elif command -v perl >/dev/null 2>&1; then
    local found=0
    while IFS= read -r -d '' f; do
      local lines
      lines="$(perl -CSDA -ne 'print "$.\n" if /[\x{1F300}-\x{1FAFF}\x{2600}-\x{27BF}\x{231A}-\x{23FF}\x{2B50}\x{2B55}\x{FE0F}\x{200D}]/' "$f")"
      if [[ -n "$lines" ]]; then
        while IFS= read -r ln; do
          echo "[ERROR] Phat hien icon/emoji: ${f#$WORKSPACE_DIR/}:$ln" >&2
        done <<< "$lines"
        found=1
      fi
    done < <(find "$WORKSPACE_DIR" \
      -path "$WORKSPACE_DIR/.git" -prune -o \
      -path "$WORKSPACE_DIR/.agents" -prune -o \
      -path "$WORKSPACE_DIR/memory" -prune -o \
      -path "$WORKSPACE_DIR/node_modules" -prune -o \
      -type f \( -name "*.md" -o -name "*.sh" -o -name "*.ps1" -o -name "*.py" -o -name "*.yml" -o -name "*.yaml" -o -name "*.json" -o -name "*.txt" -o -name ".geminiignore" -o -name ".gitignore" -o -name ".gitattributes" -o -path "$WORKSPACE_DIR/.githooks/*" \) -print0)
    if [[ "$found" -ne 0 ]]; then
      echo "[BLOCKED] Hay xoa toan bo icon/emoji roi chay lai ./sync.sh." >&2
      exit 1
    fi
  else
    echo "[WARN] Khong tim thay python3 hoac perl de quet icon. Bo qua buoc kiem tra." >&2
  fi
}

echo "[INFO] Dang kiem tra icon/emoji trong workspace..."
check_no_icons
echo "[OK] Khong phat hien icon/emoji."

mkdir -p "$SKILLS_TARGET" "$WORKSPACE_DIR/memory/archive"

# 1. Symlink workspace root, GEMINI.md & .geminiignore (dung -sfn de an toan voi thu muc)
ln -sfn "$WORKSPACE_DIR" "$WORKSPACE_LINK"
echo "[INFO] Linked workspace: ~/.gemini/workspace -> $WORKSPACE_DIR"

ln -sfn "$WORKSPACE_DIR/GEMINI.md" "$GEMINI_DIR/GEMINI.md"
echo "[INFO] Linked rules: ~/.gemini/GEMINI.md"

if [[ -f "$WORKSPACE_DIR/.geminiignore" ]]; then
  ln -sfn "$WORKSPACE_DIR/.geminiignore" "$HOME/.geminiignore"
  echo "[INFO] Linked ignore: ~/.geminiignore"
fi

# 2. Don cac symlink skill cu de tranh link chet
find "$SKILLS_TARGET" -maxdepth 1 -type l -delete

# 3. Quet SKILL.md, lay dung 'name:' tu frontmatter va kiem tra trung ten
CONFLICT=0
while IFS= read -r -d '' skill_file; do
  skill_dir="$(dirname "$skill_file")"

  skill_name="$(awk '
    /^---[[:space:]]*$/ { in_fm = !in_fm; next }
    in_fm && /^name:[[:space:]]*/ {
      sub(/^name:[[:space:]]*/, "")
      gsub(/["'\''\r]/, "")
      gsub(/[[:space:]]+$/, "")
      print
      exit
    }
  ' "$skill_file")"

  skill_name="${skill_name:-$(basename "$skill_dir")}"
  target_link="$SKILLS_TARGET/$skill_name"

  if [[ -L "$target_link" || -e "$target_link" ]]; then
    existing_src="$(readlink "$target_link" 2>/dev/null || echo "$target_link")"
    echo "[ERROR] Trung ten skill '/$skill_name':" >&2
    echo "   - Da lien ket: $existing_src" >&2
    echo "   - Bi trung voi: $skill_dir" >&2
    CONFLICT=1
    continue
  fi

  ln -sfn "$skill_dir" "$target_link"
  echo "[INFO] Linked skill: /$skill_name -> ${skill_dir#$WORKSPACE_DIR/}"
done < <(find "$WORKSPACE_DIR/skills" -type f -name "SKILL.md" -print0)

# 4. Tu dong kich hoat Git hooks (.githooks/pre-commit & post-merge)
if [[ -d "$WORKSPACE_DIR/.githooks" ]] && command -v git >/dev/null 2>&1 && git -C "$WORKSPACE_DIR" rev-parse --git-dir >/dev/null 2>&1; then
  chmod +x "$WORKSPACE_DIR/.githooks/"* "$WORKSPACE_DIR/scripts/check-icons.py" 2>/dev/null || true
  git -C "$WORKSPACE_DIR" config core.hooksPath .githooks
  echo "[INFO] Enabled git hooks: .githooks/"
fi

if [[ "$CONFLICT" -ne 0 ]]; then
  echo "[WARN] Sync hoan tat nhung co skill bi trung ten. Hay xoa hoac doi ten skill trung roi chay lai." >&2
  exit 1
fi

echo "[OK] Sync hoan tat. Mo Antigravity va go '/' de kiem tra."
