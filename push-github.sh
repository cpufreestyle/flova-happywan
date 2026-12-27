#!/usr/bin/env bash
# 用法（在你 Mac 上、仓库目录内执行）：
#   ./push-github.sh git@github.com:你的账号/qoder-flova-challenge.git
#   ./push-github.sh https://github.com/你的账号/qoder-flova-challenge.git
set -euo pipefail
REPO="${1:?缺少仓库地址：./push-github.sh <github-repo-url>}"
git init -q 2>/dev/null || true
git add -A
git -c user.name="${GIT_AUTHOR_NAME:-$(whoami)}" commit -q -m "Qoder×Flova 参赛工作区（完整版）" 2>/dev/null || echo "(无新增改动，跳过提交)"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO"
git push -u origin main
echo "完成：$REPO"
