#!/bin/bash
# Every check that has to pass before a PR. The Stop hook of a cloud session and CI both run it,
# so it works from a fresh clone on Ubuntu, runs every check even after one fails, and takes
# under a minute. The checks that need a model or a look are in .claude/skills/verify/SKILL.md.
cd "$(dirname "$0")/.." || exit 1
ROOT=$PWD
export PYTHONDONTWRITEBYTECODE=1
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
FAILED=()

run() { # run <name> <command...>: keep the output only when the check fails
  local name=$1
  shift
  if "$@" > "$TMP/out.log" 2>&1; then
    echo "ok    $name"
  else
    echo "FAIL  $name"
    grep -v '^(pass)' "$TMP/out.log" | sed 's/^/      /' | tail -n 40
    FAILED+=("$name")
  fi
}

# The viewer and the Review page read and write AVIF stills.
python3 -c "from PIL import features; assert features.check('avif')" 2> /dev/null ||
  python3 -m pip install --quiet 'pillow>=11.3' > /dev/null 2>&1

frontmatter() { # every skill loads under its folder's name, with fields YAML reads as strings
  python3 - <<'EOF'
import pathlib, re, sys
bad = []
for f in sorted(pathlib.Path('skills').glob('*/SKILL.md')):
    text = f.read_text()
    m = re.match(r'---\n(.*?)\n---\n', text, re.S)
    if not m:
        bad.append(f'{f}: the file does not open with frontmatter')
        continue
    fields = dict(line.split(': ', 1) for line in m.group(1).splitlines() if ': ' in line)
    if fields.get('name') != f.parent.name:
        bad.append(f'{f}: name is not {f.parent.name}')
    if not fields.get('description'):
        bad.append(f'{f}: no description')
    hint = fields.get('argument-hint')
    if hint and not (hint.startswith('"') and hint.endswith('"')):
        bad.append(f'{f}: argument-hint is not quoted, so YAML reads [a] as a list')
print('\n'.join(bad))
sys.exit(1 if bad else 0)
EOF
}

links() { # a link from one skill file to another names a file that exists
  python3 - <<'EOF'
import pathlib, re, sys
bad = []
for f in sorted(pathlib.Path('skills').glob('*/*.md')):
    for target in re.findall(r'\]\(([^)#]+)(?:#[^)]*)?\)', f.read_text()):
        if '://' not in target and not (f.parent / target).exists():
            bad.append(f'{f}: {target} does not exist')
print('\n'.join(bad))
sys.exit(1 if bad else 0)
EOF
}

viewer() { # design-delta's page builds from its sample with no warning, in both languages
  local dir=$TMP/viewer v=$ROOT/skills/design-delta/viewer
  cp -R "$ROOT/skills/design-delta/evals/viewer-sample" "$dir" &&
    python3 "$v/build.py" "$dir" > /dev/null &&
    python3 "$v/validate.py" "$dir" | tee "$TMP/validate.log" &&
    grep -q ' 0 errors · 0 warnings' "$TMP/validate.log" &&
    python3 "$v/build.py" "$dir" --data delta.zh.json --out index-zh.html > /dev/null &&
    python3 "$v/validate.py" "$dir" --data delta.zh.json
}

viewer_same() { # a Before and an After that look the same get exactly one warning
  local dir=$TMP/same v=$ROOT/skills/design-delta/viewer
  cp -R "$ROOT/skills/design-delta/evals/viewer-sample" "$dir" &&
    cp "$dir/s1/before-1440.avif" "$dir/s1/after-1440.avif" &&
    python3 "$v/build.py" "$dir" > /dev/null
  python3 "$v/validate.py" "$dir" | tee "$TMP/same.log"
  [ "$(grep -c 'WARN' "$TMP/same.log")" = 1 ] &&
    grep -q 'c1 at 1440: Before and After look the same (0 pixels apart)' "$TMP/same.log"
}

review() { # design-lessons' page builds from its sample
  local dir=$TMP/review e=$ROOT/skills/design-lessons/evals
  mkdir -p "$dir" && cp "$e/review-sample.json" "$dir/review.json" && cp -R "$e/ex" "$dir/" &&
    python3 "$ROOT/skills/design-lessons/review/build.py" "$dir" | tee "$TMP/review.log" &&
    grep -q '2 review, 1 rereview, 0 back, 1 thin' "$TMP/review.log"
}

morph() { # design-morph's engine and checker pass every sample
  (cd "$ROOT/skills/design-morph" && node evals/run.mjs) | tee "$TMP/morph.log"
  grep -Eq '^All [0-9]+ passed$' "$TMP/morph.log"
}

run "skill frontmatter" frontmatter
run "links between skill files" links
run "directory/ matches skills/" node directory.mjs --check
run "design-delta viewer sample" viewer
run "design-delta same-still warning" viewer_same
run "design-lessons review sample" review
run "design-morph engine samples" morph

if command -v claude > /dev/null; then
  run "plugin manifest" claude plugin validate .
  run "directory edition" claude plugin validate directory --profile directory
  run "Nudge tests" claude plugin test .
else
  echo "FAIL  claude is not installed (npm install -g @anthropic-ai/claude-code): the manifest and the Nudge are unchecked"
  FAILED+=("claude CLI")
fi

if [ ${#FAILED[@]} -gt 0 ]; then
  echo
  echo "Failed: $(IFS=,; echo "${FAILED[*]}" | sed 's/,/, /g')"
  exit 1
fi
echo
echo "All checks passed"
