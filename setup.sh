#!/bin/bash
# ============================================================
# Webnovel Writer for Codex — 一键安装脚本 (macOS)
# ============================================================

set -e

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║       📖 Webnovel Writer for Codex 安装程序 (macOS)         ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "❌ 未找到 Python3，请先安装："
    echo "   brew install python3"
    echo "   或从 https://www.python.org/downloads/ 下载"
    exit 1
fi

PYTHON_VERSION=$(python3 --version 2>&1)
echo "✅ Python: $PYTHON_VERSION"

# 检查 pip
if ! command -v pip3 &> /dev/null; then
    echo "❌ 未找到 pip3，正在尝试修复..."
    python3 -m ensurepip --upgrade 2>/dev/null || {
        echo "   请手动安装 pip: python3 -m ensurepip --upgrade"
        exit 1
    }
fi
echo "✅ pip3 已就绪"

# 安装依赖
echo ""
echo "📦 正在安装 Python 依赖..."
pip3 install -r requirements.txt --quiet --break-system-packages 2>/dev/null || \
pip3 install -r requirements.txt --quiet 2>/dev/null || {
    echo "⚠️  pip 安装跳过（依赖可能已内置）"
}

# 创建必要目录
echo "📁 正在创建项目运行时目录..."
mkdir -p .webnovel/tmp
mkdir -p .webnovel/summaries

# 设置脚本权限
chmod +x scripts/*.py 2>/dev/null
chmod +x setup.sh

# 验证安装
echo ""
echo "🔍 验证安装..."
if python3 -X utf8 scripts/webnovel.py --help > /dev/null 2>&1; then
    echo "✅ webnovel.py 入口正常"
else
    echo "⚠️  webnovel.py 验证失败，可能需要安装额外依赖"
fi

# 复制环境配置
if [ ! -f .env ]; then
    cp .env.example .env 2>/dev/null || true
    echo "📝 已创建 .env 配置文件（RAG 功能可选配置）"
fi

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    ✅ 安装完成！                             ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "🎯 下一步："
echo "   1. 在 Codex Desktop App 中打开此文件夹"
echo "   2. 在对话框中说：「我想写一本小说」"
echo "   3. 按提示填写书名、作者、题材即可开始创作"
echo ""
echo "💡 提示："
echo "   - 首次使用建议先聊构想，再初始化项目"
echo "   - 如需 RAG 功能，请编辑 .env 填写 API Key"
echo "   - 如需可视化面板，运行: python3 -X utf8 -m dashboard"
echo "   - 遇问题查看 README.md 或 docs/ 目录"
echo ""
