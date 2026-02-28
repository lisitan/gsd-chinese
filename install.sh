#!/bin/bash

# GSD 中文版安装脚本
# 基于 get-shit-done-cc v1.22.0 汉化版

set -e

CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$HOME/.claude-gsd-backup-$(date +%Y%m%d%H%M%S)"

echo "================================================"
echo " GSD 中文版安装脚本 v1.22.0"
echo "================================================"
echo ""

# 检查 ~/.claude 目录是否存在
if [ ! -d "$CLAUDE_DIR" ]; then
  echo "错误：未找到 ~/.claude 目录"
  echo "请先安装 Claude Code，然后再运行此脚本"
  exit 1
fi

# 检查是否已安装 GSD
if [ -d "$CLAUDE_DIR/get-shit-done" ]; then
  echo "检测到已安装 GSD，正在备份到："
  echo "  $BACKUP_DIR"
  mkdir -p "$BACKUP_DIR"
  cp -r "$CLAUDE_DIR/get-shit-done" "$BACKUP_DIR/" 2>/dev/null || true
  cp "$CLAUDE_DIR"/gsd-*.json "$BACKUP_DIR/" 2>/dev/null || true
  cp "$CLAUDE_DIR"/agents/gsd-*.md "$BACKUP_DIR/" 2>/dev/null || true
  echo "备份完成"
  echo ""
fi

# 下载压缩包（从 GitHub releases 下载）
RELEASE_URL="https://github.com/lisitan/gsd-chinese/releases/latest/download/gsd-chinese-v1.22.0.tar.gz"

echo "正在下载 GSD 中文版..."
if command -v curl &> /dev/null; then
  curl -L "$RELEASE_URL" -o /tmp/gsd-chinese.tar.gz
elif command -v wget &> /dev/null; then
  wget -O /tmp/gsd-chinese.tar.gz "$RELEASE_URL"
else
  echo "错误：需要 curl 或 wget"
  exit 1
fi

echo "正在安装..."

# 解压到 ~/.claude
cd "$CLAUDE_DIR"
tar -xzf /tmp/gsd-chinese.tar.gz

# 确保 agents 目录存在
mkdir -p "$CLAUDE_DIR/agents"

echo ""
echo "================================================"
echo " 安装完成！"
echo "================================================"
echo ""
echo "现在可以使用以下命令："
echo "  /gsd:help        - 查看所有命令"
echo "  /gsd:new-project - 初始化新项目"
echo "  /gsd:progress    - 查看项目进度"
echo ""
echo "如需恢复英文版，备份位于："
echo "  $BACKUP_DIR"
echo ""

# 清理临时文件
rm -f /tmp/gsd-chinese.tar.gz
