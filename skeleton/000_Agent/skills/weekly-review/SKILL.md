---
name: weekly-review
description: 读一周的日记 → 出个人周报（数据概览 / 收获 / 洞察 / 警惕模式 / 下周建议）。触发：/weekly-review、「帮我做这周的周报」「本周总结」「上周 review」。读 300_Personal/Calendar/ 的周 folder。不写文章、不做月报（→ monthly-review）。
---

# weekly-review — 个人周报

## 边界
**负责**：读一周日记 → 出一份个人周报 + 更新目标周进度
**不负责**：不写日记本身（你自己每天填）、不做月报（→ monthly-review）

## 路径

```
CALENDAR = 300_Personal/Calendar/     周 folder：YYYY/M. Month/W## - DD to DD/
GOALS    = 300_Personal/_tracker/GOALS.md
```

## 流程

### Step 1：定位 week folder
- `/weekly-review W17` → 处理 W17；`/weekly-review` → 自动找上一周
- 用 `Bash: date +%Y-%m-%d` 算当前 / 上一周
- 确认 folder 内有日记（`DD-MM-YYYY.md`）；不足 7 篇也继续，报告里标注

### Step 2：读所有日记
读该 folder 内的日记，关注：意识流 / 想法 / 完成情况（`[x]` vs `[ ]`）/ 复盘 /「明天改变一件事」

### Step 3：产出周报
写入 `<week folder>/W## 周报.md`，结构：
1. **本周数据概览**（每天精力 / 专注 / 关键词，做成表）
2. **趋势线**（一句话总结能量 / 专注曲线）
3. **本周收获**（完成了什么，引用具体事件）
4. **洞察**（从意识流 + 想法归纳，**直接引用你的原话**用 blockquote）
5. **警惕模式**（重复出现的负面 pattern，要具体）
6. **下周建议**（具体 + 可执行）
7. **一句话总结**（金句风格）

### Step 4：目标周进度（_tracker 整合）
- Read `300_Personal/_tracker/GOALS.md`
- 根据本周日记**实证**更新目标状态 + 一句进度注（没实证不编数字、保持「待盘点」）
- 周报加一节「🎯 目标对照」：哪些 on track / 哪些落后 + 一句建议

### Step 5：回报
一句话：周报建好在哪 + 目标打点情况 + 下一步（打开 review 调整）

## 红线
- 不覆盖你手写的日记
- 引用你的原话用 `> "..."` blockquote，保留语气
- 连结到的 `[[笔记]]` 要确认真实存在
- 没实证不编数字
