#!/bin/bash
# LinkFoxAgent for Claude Code - 一键安装脚本
# 用法: curl -fsSL https://raw.githubusercontent.com/jiafar/linkfoxagent-claudecode/main/install.sh | bash

set -e

INSTALL_DIR="$HOME/.claude/linkfoxagent"
REPO="https://github.com/jiafar/linkfoxagent-claudecode.git"

echo "🦊 LinkFoxAgent for Claude Code 安装程序"
echo "========================================="
echo ""

# 检查 git
if ! command -v git &> /dev/null; then
    echo "❌ 需要安装 git。请先安装 git 后重试。"
    exit 1
fi

# 安装
if [ -d "$INSTALL_DIR" ]; then
    echo "📦 检测到已安装，正在更新..."
    cd "$INSTALL_DIR"
    git pull --ff-only
else
    echo "📦 正在安装到 $INSTALL_DIR ..."
    git clone "$REPO" "$INSTALL_DIR"
fi

echo ""
echo "✅ 安装完成！"
echo ""

# 检查 API Key
if [ -z "$LINKFOXAGENT_API_KEY" ]; then
    echo "⚠️  还需要配置 API Key："
    echo ""
    echo "   1. 去 https://agent.linkfox.com 注册并获取 API Key"
    echo "   2. 运行以下命令（替换 YOUR_KEY）："
    echo ""
    echo "   echo 'export LINKFOXAGENT_API_KEY=YOUR_KEY' >> ~/.zshrc"
    echo "   source ~/.zshrc"
    echo ""
else
    echo "✅ API Key 已配置"
fi

echo "🚀 安装完成！在任意项目中启动 claude 即可使用。"
