#!/bin/bash
# 🚀 一键部署 9iiuu 个人主页
# 用法: bash deploy-9iiuu.sh <你的github-token>

set -e
TOKEN=$1
USER="1762103208-jpg"
DIR="$(cd "$(dirname "$0")" && pwd)"

if [ -z "$TOKEN" ]; then
    echo "用法: bash deploy-9iiuu.sh <github-token>"
    exit 1
fi

echo "📦 创建仓库..."
curl -s -X POST "https://api.github.com/user/repos" \
    -H "Authorization: Bearer $TOKEN" \
    -H "Accept: application/vnd.github+json" \
    -d '{"name":"9iiuu","description":"✨ 9iiuu | Personal Page","auto_init":false}' | head -1

echo "📤 推送代码..."
cd "$DIR"
[ -d .git ] || git init
git add -A
git commit -m "🎉 9iiuu page" --allow-empty
git remote remove origin 2>/dev/null
git remote add origin "https://${USER}:${TOKEN}@github.com/${USER}/9iiuu.git"
git branch -M main
git push -u origin main --force

echo "🌐 启用 Pages..."
curl -s -X POST "https://api.github.com/repos/${USER}/9iiuu/pages" \
    -H "Authorization: Bearer $TOKEN" \
    -d '{"source":{"branch":"main","path":"/"}}' | head -1

echo ""
echo "✅ 完成！访问: https://${USER}.github.io/9iiuu/"
echo "⚠️ 记得撤销 token!"
