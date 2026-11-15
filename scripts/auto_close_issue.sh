#!/usr/bin/env bash
set -euo pipefail

: "${GITHUB_API_URL:=https://api.github.com}"
: "${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is not set}"
: "${ISSUE_NUMBER:?ISSUE_NUMBER is not set}"
: "${GITHUB_TOKEN:?GITHUB_TOKEN is not set}"

issue_url="${GITHUB_API_URL%/}/repos/${GITHUB_REPOSITORY}/issues/${ISSUE_NUMBER}"
echo "Closing issue ${ISSUE_NUMBER} in ${GITHUB_REPOSITORY}..."

response=$(curl -fsSL -X PATCH -H 'Authorization: Bearer ${GITHUB_TOKEN}' -H 'Accept: application/vnd.github+json' -d '{"state":"closed"}' "${issue_url}")
echo "GitHub API response:"
echo "${response}"
echo "Closed issue ${ISSUE_NUMBER}."