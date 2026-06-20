---
name: monthly-review
description: 读一个月的日记 + 周报 → 出个人月报（跨周 pattern + 月度成就 + 月目标复盘 + 下月承诺）。触发：/monthly-review、「帮我做这个月月报」「本月总结」。先有周报更好。不做周报（→ weekly-review）。
---

# monthly-review — 个人月报

## 边界
**负责**：读一月日记 + 周报 → 跨周 pattern 分析 + 月报 + 月目标复盘
**不负责**：不取代周报（先有周报更好）

## 路径

```
CALENDAR = 300_Personal/Calendar/     月 folder：YYYY/M. Month/
GOALS    = 300_Personal/_tracker/GOALS.md
```

## 流程

### Step 1：定位 month folder + 检查
- `/monthly-review M4` → 4 月；`/monthly-review` → 上个月
- 确认该月有周 folder + 周报；缺周报 → 提示先补 `/weekly-review`（也可带部分数据继续）

### Step 2：读周报 + 日记
读该月所有周报 + 所有日记（~28-31 篇）

### Step 3：跨周 pattern 识别（月报的核心价值）
找出**单周看不到的 pattern**：
1. 重复出现 ≥3 次的主题（→ root cause 信号）
2. 每周都提但没推进的事（→ 拖延 pattern）
3. 出现次数递减的事（→ 正在好转）
4. 月底新出现的主题（→ 月度新议题）

### Step 4：产出月报
先 `mkdir` 月度 folder，写入 `300_Personal/Calendar/YYYY/M. Month/M# 月报/M# 个人月报.md`，结构：
1. **本质一句话**（这个月对你是什么月）
2. **N 周能量曲线**（每周精力 / 专注 / 主轴事件，表格）
3. **N 大成就**（outcome 级，不是 task）
4. **重大内在转变**（月初 vs 月末对比）
5. **跨周 patterns**（每个 pattern 列出哪几周出现 + 结论）
6. **未解问题**（诚实列 + 下月建议）
7. **下月 N 个承诺**（具体 + 可执行）
8. **一句话总结**（金句，bold）

### Step 5：月目标复盘 + 定下月目标（_tracker 整合）
1. 复盘当月：Read GOALS.md 当月目标 → 逐条判 ✅ / 🟡 / ❌ + 实证（不编数字）
2. 写进月报「🎯 月目标复盘」
3. 归档：当月目标从 GOALS.md 移除（留月报 link，保持嵌入精瘦）
4. 陪用户定下月目标（只给候选，用户拍板）：年度对照 + 上月未完成项 + PROBLEMS 候选
5. 用户确认后写入 GOALS.md 当月区

### Step 6：回报
一句话：月报建好在哪 + 几个跨周 pattern + 月目标复盘情况

## 红线
- 不覆盖你手写内容
- 没实证不编数字，未达成诚实标
- 月报要有「跨周 pattern」这种周报看不到的东西
- 连结的 `[[笔记]]` / `[[周报]]` 要确认存在
