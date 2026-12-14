#!/usr/bin/env bash
# Publish a day's prompt: update LATEST.md, push, and cut a release
# (watchers get an email, releases.atom gets an entry).
#
# Usage: ./publish.sh prompts/YYYY-MM-DD-slug.md
set -euo pipefail

file="$1"
repo="georgemayer/prompt-a-day"
date="$(basename "$file" | cut -c1-10)"
title="$(head -n1 "$file" | sed 's/^# //')"

cp "$file" LATEST.md

git add "$file" LATEST.md
git commit -m "Prompt for $date: ${title##*· }"
git push

gh release create "$date" --repo "$repo" --title "$title" --notes-file "$file"

echo "Published: https://github.com/$repo/releases/tag/$date"
