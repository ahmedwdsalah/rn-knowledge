#!/bin/sh
# Incremental sync of the React Native docs tree into this MCP mirror.
# Only the doc trees are materialized; blobless shallow fetch keeps .git small.
# Incremental only: never clones, never deletes, never rsync --delete.
set -e
cd "$(dirname "$0")"

UPSTREAM=https://github.com/facebook/react-native-website.git
BRANCH=main
PATHS="docs website/blog website/architecture website/community website/contributing website/core website/modules website/releases"

echo "fetching $UPSTREAM ($BRANCH, blobless) ..."
git fetch --depth=1 --filter=blob:none "$UPSTREAM" "$BRANCH"
NEW_COMMIT=$(git rev-parse FETCH_HEAD)

# Tree-level diff: needs no blobs, so nothing is downloaded just to compare.
DIFF=$(git diff-tree -r --name-status HEAD FETCH_HEAD -- $PATHS || true)
if [ -z "$DIFF" ]; then
  echo "docs already up to date at $NEW_COMMIT"
  exit 0
fi

APPLY=$(printf '%s\n' "$DIFF" | grep -vc '^D' || true)
GONE=$(printf '%s\n' "$DIFF" | grep -c '^D' || true)

if [ "$APPLY" = 0 ]; then
  echo "nothing to apply at $NEW_COMMIT: upstream deleted $GONE file(s), kept locally by design"
  exit 0
fi

# Only check out paths that still exist upstream.
PRESENT=""
for p in $PATHS; do
  if git cat-file -e "FETCH_HEAD:$p" 2>/dev/null; then
    PRESENT="$PRESENT $p"
  fi
done

echo "syncing docs to $NEW_COMMIT ($APPLY added/modified, $GONE deleted upstream) ..."
git checkout FETCH_HEAD -- $PRESENT

echo "files: $(find $PATHS -type f 2>/dev/null | wc -l | tr -d ' ')"
echo "size:  $(du -sch $PATHS 2>/dev/null | tail -1 | cut -f1)"
echo "done. commit when you want: git add -A && git commit -m 'docs: sync react-native docs to upstream main ($NEW_COMMIT)'"
