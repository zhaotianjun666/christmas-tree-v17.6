#!/usr/bin/env bash
# 一键部署 christmas-tree-v17.6 到 GitHub Pages
# 用法: GH_USER=你的用户名 GH_TOKEN=你的PAT REPO=christmas-tree-v17.6 ./deploy.sh
set -euo pipefail

GH_USER="${GH_USER:?请设置 GH_USER（GitHub 用户名）}"
GH_TOKEN="${GH_TOKEN:?请设置 GH_TOKEN（Personal Access Token，需 repo 权限）}"
REPO="${REPO:-christmas-tree-v17.6}"
BRANCH="${BRANCH:-main}"
API="https://api.github.com"

cd "$(dirname "$0")"

auth=(-H "Authorization: Bearer ${GH_TOKEN}" -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28")

echo "==> 1/4 检查仓库是否存在"
if curl -fsS "${auth[@]}" "${API}/repos/${GH_USER}/${REPO}" >/dev/null 2>&1; then
  echo "    仓库已存在，直接复用"
else
  echo "    创建公开仓库 ${REPO}"
  curl -fsS -X POST "${auth[@]}" "${API}/user/repos" \
    -d "{\"name\":\"${REPO}\",\"private\":false,\"description\":\"Snow night sparkle Christmas tree\",\"auto_init\":false}" >/dev/null
  sleep 2
fi

echo "==> 2/4 推送代码"
git init -q 2>/dev/null || true
git symbolic-ref HEAD "refs/heads/${BRANCH}" 2>/dev/null || true
git add -A
git -c user.name="${GH_USER}" -c user.email="${GH_USER}@users.noreply.github.com" \
    commit -q -m "deploy: christmas tree v17.6" 2>/dev/null || echo "    无新改动，跳过提交"
git remote remove origin 2>/dev/null || true
git remote add origin "https://${GH_USER}:${GH_TOKEN}@github.com/${GH_USER}/${REPO}.git"
git push -q -f origin "HEAD:${BRANCH}"

echo "==> 3/4 开启 GitHub Pages"
curl -fsS -X POST "${auth[@]}" "${API}/repos/${GH_USER}/${REPO}/pages" \
  -d "{\"source\":{\"branch\":\"${BRANCH}\",\"path\":\"/\"}}" >/dev/null 2>&1 \
  || curl -fsS -X PUT "${auth[@]}" "${API}/repos/${GH_USER}/${REPO}/pages" \
       -d "{\"source\":{\"branch\":\"${BRANCH}\",\"path\":\"/\"}}" >/dev/null 2>&1 || true

URL="https://${GH_USER}.github.io/${REPO}/"
echo "==> 4/4 等待站点生效: ${URL}"
for i in $(seq 1 30); do
  code=$(curl -s -o /dev/null -w '%{http_code}' "$URL" || true)
  if [ "$code" = "200" ]; then
    echo "✅ 部署成功: ${URL}"
    exit 0
  fi
  sleep 10
done
echo "⚠️ 已推送并开启 Pages，站点可能仍在构建（通常 1-3 分钟）。稍后访问: ${URL}"
