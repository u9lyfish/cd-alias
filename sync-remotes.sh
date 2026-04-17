#!/bin/zsh
#
# Push to both remotes, rewriting the clone URL in README.md for each.
#
# Working copy keeps the origin (GitHub) URL as canonical.
# For byted, the script detaches HEAD, swaps the URL, amends the tip
# commit, force-pushes, then returns to the original branch untouched.
#

set -euo pipefail

GITHUB_URL="git@github.com:u9lyfish/cd-alias.git"
BYTED_URL="git@code.byted.org:liuyuyang.benjamin/cd-alias.git"

BRANCH=$(git symbolic-ref --short HEAD)

if ! git diff --quiet || ! git diff --cached --quiet; then
  print -u2 "error: working tree not clean — commit or stash first"
  exit 1
fi

# --- origin (GitHub) — push as-is ---
print "Pushing to origin ($BRANCH)..."
git push origin "$BRANCH"

# --- byted — swap URL, amend, force-push, restore ---
print "Pushing to byted ($BRANCH)..."

git checkout --detach HEAD --quiet
sed -i '' "s|${GITHUB_URL}|${BYTED_URL}|g" README.md
git add README.md
git commit --quiet --amend --no-edit

git push byted HEAD:"refs/heads/$BRANCH" --force

git checkout "$BRANCH" --quiet

print "Done. Both remotes updated."
