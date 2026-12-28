#!/bin/sh
# Compares the working tree with the base; this build's own check scripts are left out.
cd "$(git rev-parse --show-toplevel)" || exit 1
base=procurator/0482c6442135f8f2
git rev-parse -q --verify "$base" >/dev/null || base=origin/$base
own=':(exclude).procurator/checks/0bf64bae398711fc'
changed=$(git diff --no-renames --name-status "$base" -- . "$own") || { echo "FAIL: cannot diff against $base"; exit 1; }
new=$(git ls-files --others --exclude-standard -- . "$own") || exit 1
tab=$(printf '\t')
all=$( { printf '%s\n' "$changed"; printf '%s\n' "$new" | sed "/./s/^/A$tab/"; } | sed '/^$/d')
bad=$(printf '%s\n' "$all" | grep -Ev "^D$tab(app|tests)/__pycache__/[^/]+\.pyc\$|^A$tab\.gitignore\$")
[ -z "$bad" ] || { echo "FAIL: unexpected changes: $(printf '%s' "$bad" | tr '\n\t' '; ')"; exit 1; }
[ "$(printf '%s\n' "$all" | grep -c "^D$tab")" -eq 5 ] || { echo "FAIL: expected 5 deleted .pyc files"; exit 1; }
printf '%s\n' "$all" | grep -q "^A$tab\.gitignore\$" || { echo "FAIL: .gitignore not added"; exit 1; }
echo "OK: diff is 5 .pyc deletions plus .gitignore"
