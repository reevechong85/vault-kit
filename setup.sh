#!/usr/bin/env bash
# Vault-Kit installer — 把 skeleton 安装成一个独立 vault
set -euo pipefail

# --- 解析目标位置（带参数直接用；不带参数给选项菜单）---
TARGET="${1:-}"
if [ -z "$TARGET" ]; then
  OBS="$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents"
  echo "vault 装在哪？"
  echo "  1) ~/Documents/My-OS            （本地，简单）"
  [ -d "$OBS" ] && echo "  2) Obsidian iCloud 区/My-OS     （跟 Obsidian + iCloud 多设备同步）"
  echo "  3) 自己输入路径"
  read -rp "选 [默认 1]: " choice
  case "${choice:-1}" in
    2) { [ -d "$OBS" ] && TARGET="$OBS/My-OS"; } || TARGET="$HOME/Documents/My-OS" ;;
    3) read -rp "输入完整路径: " TARGET ;;
    *) TARGET="$HOME/Documents/My-OS" ;;
  esac
fi
TARGET="${TARGET/#\~/$HOME}"   # 展开 ~

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKELETON="$SCRIPT_DIR/skeleton"

# --- 安全检查 ---
if [ ! -d "$SKELETON" ]; then
  echo "❌ 找不到 skeleton/（你在 vault-kit 目录里跑吗？）"; exit 1
fi
if [ -e "$TARGET" ] && [ -n "$(ls -A "$TARGET" 2>/dev/null)" ]; then
  echo "❌ $TARGET 已存在且非空 —— 换一个空位置，绝不覆盖你的现有文件。"; exit 1
fi

echo "📦 安装 vault 到：$TARGET"

# --- 1. 复制骨架 ---
mkdir -p "$TARGET"
cp -R "$SKELETON/." "$TARGET/"
echo "✅ 架构已复制"

# --- 2. vault 根目录 symlink：AI 规则 + 命令 ---
( cd "$TARGET"
  for f in CLAUDE.md AGENTS.md GEMINI.md; do
    ln -sf "000_Agent/CORE_RULES.md" "$f"
  done
  ln -sfn "000_Agent/.claude" ".claude"   # 让从 vault 根跑的 Claude Code 找到命令
)
echo "✅ vault 根 symlink 已建（CLAUDE/AGENTS/GEMINI → CORE_RULES，.claude → 000_Agent/.claude）"

# --- 3. git init ---
( cd "$TARGET"; [ -d .git ] || git init -q )
echo "✅ git 已初始化（你自己的 repo）"

# --- 3.5 初始化个人区（gitignored，从 seed 模板播种）---
mkdir -p "$TARGET/300_Personal/_tracker" "$TARGET/300_Personal/Calendar"
SEED="$TARGET/500_Resources/Templates/personal/_tracker-seed"
if [ -d "$SEED" ]; then
  for f in "$SEED"/*.md; do
    [ -e "$f" ] || continue
    dest="$TARGET/300_Personal/_tracker/$(basename "$f")"
    [ -e "$dest" ] || cp "$f" "$dest"
  done
  echo "✅ 个人追踪层已初始化（GOALS / 进度日志 / TASKS / PROBLEMS / 5 想法档 / 决策日志 / AI-CONTEXT）"
fi

# --- 4. skill 加载 ---
# 4a. 项目级（最稳）：vault 内 .claude/skills → 000_Agent/skills
#     配合根目录 .claude → 000_Agent/.claude，从 vault 根跑 Claude Code 一定找得到 skill，
#     不碰、也不依赖你的全局 ~/.claude 设置。
ln -sfn "../skills" "$TARGET/000_Agent/.claude/skills"
echo "✅ 项目级 skill link 已建（从 vault 根跑一定加载得到）"

# 4b. 全局（加分）：~/.claude、~/.codex 没有 skills 才建，绝不覆盖你现有的
link_dir () {  # $1 = 源, $2 = 目标 symlink
  if [ -e "$2" ] || [ -L "$2" ]; then
    echo "⚠️  $2 已存在，跳过全局 link（项目级已够用）"
  else
    mkdir -p "$(dirname "$2")"; ln -s "$1" "$2"; echo "✅ 全局 symlink: $2"
  fi
}
link_dir "$TARGET/000_Agent/skills" "$HOME/.claude/skills"
link_dir "$TARGET/000_Agent/skills" "$HOME/.codex/skills"

# --- 5. 自检 ---
echo ""; echo "=== 自检 ==="
for d in 000_Agent 200_Company 300_Personal 400_Knowledge 500_Resources 600_Projects 700_Operations 800_People 900_Lab 9999_Manual; do
  [ -d "$TARGET/$d" ] && echo "✅ $d" || echo "❌ 缺 $d"
done
echo "--- skills ---"; ls -1 "$TARGET/000_Agent/skills" 2>/dev/null || echo "(空)"
echo "--- 300_Personal 是否被 git 忽略 ---"
( cd "$TARGET" && git check-ignore 300_Personal >/dev/null 2>&1 && echo "✅ 300_Personal 不进 git" || echo "⚠️ 检查 .gitignore" )

echo ""
echo "🎉 装好了！下一步："
echo "   cd \"$TARGET\""
echo "   开 Claude Code → 填 000_Agent/PERSONAL.md → /day-start 开始用"
