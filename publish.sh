#!/usr/bin/env bash
# 推送到 GitHub：GH_TOKEN=xxx bash publish.sh <账号>/<仓库>
set -euo pipefail
REPO="${1:-q119354-ui/zzsme}"
TOKEN="${GH_TOKEN:-}"
if [ -z "$TOKEN" ]; then
  echo "用法: GH_TOKEN=<token> bash publish.sh <账号>/<仓库>"
  exit 1
fi
BRANCH="$(git branch --show-current)"
OWNER="${REPO%%/*}"
BASIC="$(printf '%s:%s' "$OWNER" "$TOKEN" | base64 | tr -d '\n')"
GIT_TERMINAL_PROMPT=0 git -c credential.helper= \
  -c http.extraHeader="Authorization: Basic ${BASIC}" \
  -c http.version=HTTP/1.1 \
  push "https://github.com/${REPO}.git" "HEAD:refs/heads/${BRANCH}"
git remote set-url origin "https://github.com/${REPO}.git"
echo "==> 完成：https://github.com/$REPO"
