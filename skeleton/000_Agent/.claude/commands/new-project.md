---
description: 一键新建标准项目（从模板抽 8 层骨架 + 引导填起点文件）
---

# /new-project <项目名字>

在 `600_Projects/` 新建一个标准结构的项目。

## 流程

### Step 0 — 先讨论（如果方向还没定）
如果用户只有个模糊想法 → 先用 `brainstorming` 把方向聊清楚（本质 / 几个方向 / 选一个），别急着建文件夹。方向定了再往下。

### Step 1 — 一次问完起点信息
把要问的**一次列完**让用户一次答（别一条条挤牙膏）：
- 项目叫什么？
- 一句话目标是什么？
- 有什么硬约束 / 不做什么？
- 现在手上有什么材料 / 起点？

### Step 2 — 建骨架
从 `500_Resources/Templates/0. File Template/` 复制成 `600_Projects/<名字>/`（8 层结构）。

### Step 3 — 填起点文件
- `00 System/AI-CONTEXT.md` ← 项目级 AI 协议（目标 / 约束）
- `00 System/_current-status.md` ← 阶段 + 下一步
- `01 Source/brief.md` ← 原始需求
- `02 Plan/decisions.md` ← 已定的决策

### Step 4 — 回报
一句话：建好了，在哪，下一步做什么。
