#!/bin/bash
# diagnose-vhs.sh
# vhs 0.11 兼容性诊断脚本
# 用途: 检查 vhs 在当前环境是否能正常录 GIF（vhs 0.11 在 macOS 上有 ttyd PTY 流只录首帧的已知问题）
# 用法: bash diagnose-vhs.sh

set -e

echo "═══════════════════════════════════════"
echo "  vhs 0.11 兼容性诊断"
echo "═══════════════════════════════════════"
echo ""

# 1. 检查 vhs 是否安装
if ! command -v vhs &> /dev/null; then
  echo "❌ vhs 未安装"
  echo "   安装: brew install vhs"
  exit 1
fi
VHS_VERSION=$(vhs --version 2>&1 | grep -oE 'v?[\d.]+' | head -1)
echo "✅ vhs 已安装: $VHS_VERSION"

# 2. 检查 ttyd
if ! command -v ttyd &> /dev/null; then
  echo "❌ ttyd 未安装（vhs 依赖）"
  exit 1
fi
TTYD_VERSION=$(ttyd --version 2>&1 | head -1)
echo "✅ ttyd 已安装: $TTYD_VERSION"

# 3. 检查 ffmpeg
if ! command -v ffmpeg &> /dev/null; then
  echo "❌ ffmpeg 未安装（vhs 依赖）"
  exit 1
fi
echo "✅ ffmpeg 已安装"

# 4. 试录一个 5 秒最小测试
TEST_DIR=$(mktemp -d)
cd "$TEST_DIR"

cat > test.tape <<'EOF'
Output test.gif
Set Width 600
Set Height 300
Set Theme "TokyoNight"
Set TypingSpeed 50ms

Type "echo line1"
Enter
Sleep 1s
Type "echo line2"
Enter
Sleep 1s
Type "echo line3"
Enter
Sleep 1s
EOF

vhs test.tape &> /dev/null
sleep 2
echo ""
echo "🎬 最小测试录制完成，分析 test.gif ..."

# 5. 提取 GIF 的所有帧并计数
if [ -f test.gif ]; then
  FRAME_COUNT=$(ffmpeg -i test.gif 2>&1 | grep -oE 'fps=[\d.]+' | head -1)
  DURATION=$(ffmpeg -i test.gif 2>&1 | grep -oE 'Duration: [^\s,]+' | head -1)
  FILE_SIZE=$(ls -la test.gif | awk '{print $5}')
  echo "   文件大小: $FILE_SIZE bytes"
  echo "   $DURATION"
  echo "   $FRAME_COUNT"

  # 6. 判定
  if [ "$FILE_SIZE" -lt 50000 ]; then
    echo ""
    echo "⚠️  警告: 文件 < 50KB,可能是 vhs 0.11 在本机环境的已知 bug (ttyd PTY 只录首帧)"
    echo "   影响: 录出来的 GIF 只显示首字符,无法用作 showcase"
    echo "   决策: 改用以下方案之一:"
    echo "     A) 手动终端录屏 (macOS: Cmd+Shift+5) + ffmpeg 转 GIF"
    echo "     B) 升级 vhs / 换 terminalizer / asciinema"
    echo "     C) 等 vhs 0.12 修复"
    EXIT_CODE=1
  else
    echo ""
    echo "✅ vhs 在本机环境工作正常,可以用 demo.tape 录 showcase"
    EXIT_CODE=0
  fi
else
  echo ""
  echo "❌ test.gif 未生成,vhs 录制失败"
  EXIT_CODE=2
fi

# 清理
rm -rf "$TEST_DIR"

echo ""
echo "═══════════════════════════════════════"
echo "  诊断完成"
echo "═══════════════════════════════════════"

# 退出码: 0=vhs 正常, 1=只录首帧(vhs 0.11 bug), 2=录制失败
exit $EXIT_CODE
