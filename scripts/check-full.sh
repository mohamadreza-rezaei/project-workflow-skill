#!/bin/sh
set -eu

for hook in .githooks/pre-commit .githooks/pre-push skills/project-workflow/references/hooks/pre-commit skills/project-workflow/references/hooks/pre-push; do
    test -x "$hook"
    sh -n "$hook"
done

python3 - <<'PY'
import json
import re
from pathlib import Path

json.loads(Path("profile.example.json").read_text())
skill = Path("skills/project-workflow/SKILL.md")
metadata = skill.read_text().split("---", 2)[1]
assert re.search(r"^name: project-workflow$", metadata, re.M)
assert re.search(r"^description: .+", metadata, re.M)
for document in (Path("README.md"), *skill.parent.rglob("*.md")):
    for target in re.findall(r"\]\(([^)]+)\)", document.read_text()):
        if "://" not in target:
            assert (document.parent / target).exists(), (document, target)
PY
