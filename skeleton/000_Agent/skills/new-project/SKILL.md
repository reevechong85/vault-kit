---
name: new-project
description: 一键新建标准项目 —— 从模板抽 8 层骨架 + 引导填好起点文件，让项目立刻能跑、能让其他 AI（Claude / Codex / Gemini）接手。当用户说「开个新项目」「新建项目」「起一个 project」「/new-project <名字>」，或明确要为某件事建立正式项目文件夹时触发。可选先用 brainstorming 讨论清楚再建。此 skill 只建项目骨架 + 填起点，不写项目内容本体、不替用户做方向决策。
---

# new-project — 新建标准项目

在 `600_Projects/` 新建一个标准结构（8 层 lifecycle）的项目，并填好起点文件，让项目立刻能跑、能记录、能让其他 AI 接手。

## 用法
- `/new-project <项目名>` —— 直接指定名字
- `/new-project` 或「帮我开个新项目」 —— 先问用户项目名

## 流程

### Step 0 — 先讨论（如果方向还没定）
如果用户只有个模糊想法 → 先用 `brainstorming` 把方向聊清楚（本质 / 几个方向 / 选一个），别急着建文件夹。方向定了再往下。

### Step 1 — 一次问完起点信息
把要问的**一次列完**让用户一次答（别一条条挤牙膏）：
- 项目叫什么？
- 一句话目标是什么？
- 有什么硬约束 / 不做什么？
- 现在手上有什么材料 / 起点？

### Step 2 — 建骨架 + AI 入口 symlink
从 `500_Resources/Templates/0. File Template/` 复制成 `600_Projects/<名字>/`（8 层结构）。复制后删掉 `.DS_Store`（`find "$DST" -name ".DS_Store" -delete`）。
然后在项目根建三个 symlink，让 Claude / Codex / Gemini 进项目都自动加载同一份 AI-CONTEXT：
```bash
ln -s "00 System/AI-CONTEXT.md" "$DST/CLAUDE.md"
ln -s "00 System/AI-CONTEXT.md" "$DST/AGENTS.md"
ln -s "00 System/AI-CONTEXT.md" "$DST/GEMINI.md"
```

### Step 3 — 填起点文件
- `00 System/AI-CONTEXT.md` ← 项目级 AI 协议（目标 / 约束）
- `00 System/README.md` ← 项目名 + 电梯演讲 2-3 句（给人看的）
- `00 System/_current-status.md` ← 阶段 + 下一步
- `01 Source/brief.md` ← 原始需求
- `02 Plan/decisions.md` ← 已定的决策
- `.env.example` ← 项目要接外部服务就列 key 名（只写名字不写真实值）；不需要就写 `# This project needs no credentials`

注意：`04 Run/` 和 `05 Review/` 刻意留空，不预建 log 文件 —— 之后有事发生才建带日期的文件（`YYYY-MM-DD-topic.md`）。

### Step 4 — 回报
一句话：建好了，在哪，下一步做什么。
