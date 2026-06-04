#!/usr/bin/env bash

# validate-pr-title.sh
#
# Usage: ./validate-pr-title.sh "PR title"
#
# This script checks whether a pull request title starts with a work item ID followed by a colon.
# The pattern is: ABC-123: Short description

TITLE="$1"

if [[ -z "$TITLE" ]]; then
  echo "Usage: $0 \"<PR title>\""
  exit 1
fi

if [[ "$TITLE" =~ ^[A-Z]+-[0-9]+: ]]; then
  echo "PR title '$TITLE' is valid."
  exit 0
else
  echo "Invalid PR title: '$TITLE'"
  echo "Expected format: ABC-123: Short description"
  exit 2
fi