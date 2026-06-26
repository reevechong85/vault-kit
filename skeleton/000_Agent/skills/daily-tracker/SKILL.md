---
name: daily-tracker
description: 每日目标 / 任务 / 问题追踪层。当你执行 /day-start（早上规划 + 生成 daily note）或 /day-end（晚上复盘 + 同步）时触发。也适用于对话中说「记一下」「加任务」「这个解决了」「目标加一条」「我有个想法」—— 按规则写入 300_Personal/_tracker/ 对应文件。此 skill 不写文章、不做周报月报（→ weekly-review / monthly-review）。
---

# daily-tracker — 每日追踪层

**唯一权威规则文件**：`300_Personal/_tracker/AI-CONTEXT.md` —— 执行前必读，以它为准。本文件只放路径常数和流程速查。

## 路径常数

```
TRACKER  = 300_Personal/_tracker/        （GOALS.md / GOALS-进度日志.md / TASKS.md / PROBLEMS.md / 5 个想法档 / 决策日志.md / AI-CONTEXT.md）
CALENDAR = 300_Personal/Calendar/        （daily note 在根目录，归档进 <YYYY>/<M>. <Month>/W## DD to DD/）
TEMPLATE = 500_Resources/Templates/personal/Calendar Template.md
日记命名  = DD-MM-YYYY.md
```

## /day-start 速查（细节见 AI-CONTEXT §2）

1. 补收割昨天（若复盘空）→ 2. 归档根目录旧日记进周 folder → 3. 读三文件 → 4. 输出「今日建议」：主线 3 件 + 提醒（顺延任务 / 等回应 / 目标警示）+ 📅 周报/月报到期提醒（周一~周三查上周 `W## 周报总结与分析.md`、每月 1~5 号查上月 `M# 个人月度 Review.md`，缺了提醒一句、不自动跑）→ 5. 用户确认后用 TEMPLATE 生成今天的 note → 6. 一行回报

## /day-end 速查（细节见 AI-CONTEXT §2）

1. 读今天整篇 note（收割范围 = 全文，想法常在意识流不在 Capture）→ 2. 复盘问题一次列完 → 3. 复盘区 append（不覆盖手写）→ 4. 同步追踪文件（TASKS/PROBLEMS/想法档/GOALS/决策日志，细节见 AI-CONTEXT）→ 5. 一行回报

## 随口说速查

「记一下/加任务」→ TASKS ·「解决了」→ PROBLEMS 关卡或 TASKS 归档 ·「改目标」→ GOALS ·「有个想法」→ 5 想法档之一 ·「我矛盾 / 刚做了决定」→ [[决策日志]]。写完回一行确认。

## 红线（完整版见 AI-CONTEXT §4）

- 不删不覆盖用户手写内容；只 append / 搬运
- 不替用户决定优先级；只建议
- 没实证不编进度数字
- 300_Personal 私密，不外流

## 错误处理

- _tracker 文件不存在 → 告诉用户，问要不要重建，**不要静默新建空文件**
- 昨天的 note 找不到 → 说明情况，照常生成今天的，不阻塞
- 周 folder 命名对不上 → 参考同月现有 folder 命名风格建新的
