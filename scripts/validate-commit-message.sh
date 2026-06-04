#!/usr/bin/env bash

# validate-commit-message.sh
#
# Usage: ./validate-commit-message.sh "Commit summary"
#
# Validates that a commit message summary starts with a work item ID followed by a colon.

MESSAGE="$1"

if [[ -z "$MESSAGE" ]]; then
  echo "Usage: $0 \"<commit summary>\""
  exit 1
fi

if [[ "$MESSAGE" =~ ^[A-Z]+-[0-9]+: ]]; then
  echo "Commit message '$MESSAGE' is valid."
  exit 0
else
  echo "Invalid commit message: '$MESSAGE'"
  echo "Expected format: ABC-123: Short description"
  exit 2
fi