#!/usr/bin/env bash
# Publish a day's prompt: open its discussion, fill in the link, update LATEST.md,
# push, and cut a release (watchers get an email, releases.atom gets an entry).
#
# Usage: ./publish.sh prompts/YYYY-MM-DD-slug.md
set -euo pipefail

file="$1"
repo="georgemayer/prompt-a-day"
date="$(basename "$file" | cut -c1-10)"
title="$(head -n1 "$file" | sed 's/^# //')"

grep -q DISCUSSION_URL "$file" || { echo "$file has no DISCUSSION_URL placeholder" >&2; exit 1; }

# Discussion body: everything above "## Reply", plus the ask.
body="$(awk '/^## Reply/{exit} {print}' "$file")"
body="$body"$'\n'"## Reply here"$'\n\n'"How far off was yours? What % did you keep? (Bonus: paste the worst line.)"

ids="$(gh api graphql -f owner="${repo%/*}" -f name="${repo#*/}" -f query='
  query($owner: String!, $name: String!) {
    repository(owner: $owner, name: $name) {
      id
      discussionCategories(first: 20) { nodes { id name } }
    }
  }')"
repo_id="$(jq -r '.data.repository.id' <<<"$ids")"
category_id="$(jq -r '.data.repository.discussionCategories.nodes[] | select(.name == "Announcements") | .id' <<<"$ids")"

url="$(gh api graphql -f repositoryId="$repo_id" -f categoryId="$category_id" -f title="$title" -f body="$body" -f query='
  mutation($repositoryId: ID!, $categoryId: ID!, $title: String!, $body: String!) {
    createDiscussion(input: {repositoryId: $repositoryId, categoryId: $categoryId, title: $title, body: $body}) {
      discussion { url }
    }
  }' --jq '.data.createDiscussion.discussion.url')"

sed -i.bak "s|DISCUSSION_URL|$url|" "$file" && rm "$file.bak"
cp "$file" LATEST.md

git add "$file" LATEST.md
git commit -m "Prompt for $date: ${title##*· }"
git push

gh release create "$date" --repo "$repo" --title "$title" --notes-file "$file"

echo "Published: $url"
