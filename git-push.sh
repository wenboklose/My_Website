#!/usr/bin/env bash
set -e

# Push the current branch to the configured origin remote.
# Optionally stage all changes, commit them, and then push.
# Usage:
#   ./git-push.sh
#   ./git-push.sh -m "Commit message"
#   ./git-push.sh [-m "Commit message"] [branch]
# Example:
#   ./git-push.sh -m "Update blog post"
#   ./git-push.sh main -m "Update blog post"

commit_msg=""

usage() {
  cat <<'EOF'
Usage: ./git-push.sh [-m "commit message"] [branch]

If -m is provided, the script stages all changes and commits them first.
If branch is omitted, the current branch is used.

Examples:
  ./git-push.sh
  ./git-push.sh -m "Update content"
  ./git-push.sh main -m "Update content"
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    -m|--message)
      shift
      if [[ -z "$1" ]]; then
        echo "Error: -m|--message requires a commit message."
        usage
        exit 1
      fi
      commit_msg="$1"
      shift
      ;;
    --)
      shift
      break
      ;;
    -* )
      echo "Unknown option: $1"
      usage
      exit 1
      ;;
    *)
      branch="$1"
      shift
      break
      ;;
  esac
done

branch="${branch:-$(git branch --show-current)}"

if [[ -z "$branch" ]]; then
  echo "No branch specified and no current branch detected."
  exit 1
fi

remote="origin"

if [[ -n "$commit_msg" ]]; then
  echo "Staging all changes..."
  git add -A
  echo "Committing with message: $commit_msg"
  git commit -m "$commit_msg"
fi

echo "Pushing branch '$branch' to remote '$remote'..."
git push "$remote" "$branch"
echo "✅ Pushed '$branch' to $remote."
