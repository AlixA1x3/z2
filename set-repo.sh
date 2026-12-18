#!/bin/bash
# 将 Z2 工具箱绑定到你自己的 GitHub 仓库
# 用法: ./set-repo.sh 你的用户名/仓库名 [分支]
set -euo pipefail
repo="${1:-}"
branch="${2:-main}"
if [[ ! "$repo" =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]]; then
    echo "用法: ./set-repo.sh 用户名/仓库名 [分支]"
    exit 1
fi
dir=$(cd "$(dirname "$0")" && pwd)
sed -i "s|YOUR_GITHUB_USER/z2|$repo|g; s|AlixA1x3/z2|$repo|g" "$dir/z2.sh"
sed -i "s|^Z2_BRANCH=\"\${Z2_BRANCH:-main}\"|Z2_BRANCH=\"\${Z2_BRANCH:-$branch}\"|" "$dir/z2.sh"
echo "已写入: $repo (分支 $branch)"
grep -n '^Z2_REPO=' "$dir/z2.sh"