#!/usr/bin/env bash
# Read-only: prints the unresolved review threads of the GitLab MR for the
# current branch (or the MR given as $1) as compact JSON.
# Only performs GET requests. Never resolves, replies or modifies anything.
set -euo pipefail

if [[ $# -ge 1 ]]; then
  mr_json=$(glab mr view "$1" --output json)
else
  mr_json=$(glab mr view --output json)
fi

iid=$(jq -r '.iid' <<<"$mr_json")
project_id=$(jq -r '.project_id' <<<"$mr_json")

jq '{iid, title, web_url, source_branch, target_branch, diff_refs}' <<<"$mr_json"

glab api --paginate "projects/${project_id}/merge_requests/${iid}/discussions?per_page=100" \
  | jq -s '
      add
      | map(select(any(.notes[]; .resolvable and (.resolved | not))))
      | map({
          discussion_id: .id,
          file: (.notes[0].position.new_path // .notes[0].position.old_path),
          new_line: .notes[0].position.new_line,
          old_line: .notes[0].position.old_line,
          line_range: .notes[0].position.line_range,
          commented_on_sha: .notes[0].position.head_sha,
          notes: [.notes[] | select(.system | not) | {
            id, author: .author.username, created_at, body
          }]
        })
      | { unresolved_count: length, threads: . }'
