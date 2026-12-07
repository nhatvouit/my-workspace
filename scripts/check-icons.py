#!/usr/bin/env python3
"""Scan workspace files or staged git index for emojis/decorative icons."""

import os
import re
import subprocess
import sys

ICON_PATTERN = re.compile(
    r"[\U0001F300-\U0001FAFF\u2600-\u27BF\u231A-\u23FF\u2B50\u2B55\uFE0F\u200D]"
)
EXCLUDE_DIRS = {".git", ".agents", "memory", "node_modules"}
TARGET_EXTS = (".md", ".sh", ".ps1", ".py", ".yml", ".yaml", ".json", ".txt")
EXACT_NAMES = {".geminiignore", ".gitignore", ".gitattributes", "pre-commit", "post-merge"}


def scan_workspace(root: str) -> list[str]:
    hits: list[str] = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [d for d in dirnames if d not in EXCLUDE_DIRS]
        in_githooks = os.path.basename(dirpath) == ".githooks"
        for name in filenames:
            if not (in_githooks or name.endswith(TARGET_EXTS) or name in EXACT_NAMES):
                continue
            path = os.path.join(dirpath, name)
            rel = os.path.relpath(path, root)
            try:
                with open(path, "r", encoding="utf-8") as handle:
                    for lineno, line in enumerate(handle, 1):
                        if ICON_PATTERN.search(line):
                            hits.append(f"{rel}:{lineno}")
            except (OSError, UnicodeDecodeError):
                continue
    return hits


def scan_staged() -> list[str]:
    res = subprocess.run(
        ["git", "diff", "--cached", "--name-only", "--diff-filter=ACMR", "-z"],
        capture_output=True,
        check=True,
    )
    files_list = [
        p.decode("utf-8", errors="surrogateescape")
        for p in res.stdout.split(b"\x00")
        if p
    ]
    hits: list[str] = []
    for rel in files_list:
        blob = subprocess.run(["git", "show", f":{rel}"], capture_output=True)
        if blob.returncode != 0 or b"\x00" in blob.stdout:
            continue
        try:
            text = blob.stdout.decode("utf-8")
        except UnicodeDecodeError:
            continue
        for lineno, line in enumerate(text.splitlines(), 1):
            if ICON_PATTERN.search(line):
                hits.append(f"{rel}:{lineno}")
    return hits


def main() -> int:
    if len(sys.argv) < 2:
        print("[ERROR] Usage: check-icons.py --staged | --all <root_dir>", file=sys.stderr)
        return 2

    mode = sys.argv[1]
    if mode == "--staged":
        hits = scan_staged()
        hint = "Hay xoa icon/emoji, chay 'git add' lai roi commit."
    elif mode == "--all":
        root = sys.argv[2] if len(sys.argv) > 2 else os.getcwd()
        hits = scan_workspace(root)
        hint = "Hay xoa toan bo icon/emoji roi chay lai script sync."
    else:
        print(f"[ERROR] Unknown mode: {mode}", file=sys.stderr)
        return 2

    if hits:
        print("[ERROR] Phat hien icon/emoji trong cac file sau:", file=sys.stderr)
        for hit in hits:
            print(f"   - {hit}", file=sys.stderr)
        print(f"[BLOCKED] {hint}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
