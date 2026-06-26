---
description: 早上 2 分钟：补收割昨天 + 归档旧日记 + 从 GOALS/TASKS 给今日主线建议 + 周报/月报到期提醒 + 生成今天的 daily note。用法：/day-start
---

# /day-start — 开始今天

先触发 `daily-tracker` skill，按它的「完整流程 / day-start」执行。

> cwd = 你的 vault root。下文路径都是相对 vault root 的相对路径。

## 步骤摘要

1. **补收割**：昨天的 daily note 复盘区若是空的 → 先按 /day-end 的收割规则补同步（简短确认，不长篇大论）
2. **归档**：`300_Personal/Calendar/` 根目录的旧日记（今天以外）搬进对应周 folder（`300_Personal/Calendar/<YYYY>/<M>. <Month>/W## DD to DD/`，folder 不存在就建）
3. **建议**：读 `300_Personal/_tracker/GOALS.md` + `300_Personal/_tracker/TASKS.md` + `300_Personal/_tracker/PROBLEMS.md`，输出「今日建议」——
   - 建议主线 3 件（TASKS 🔥 区 + 昨天复盘承诺优先）
   - 提醒：顺延 ≥2 天 ⚠️ / 等回应 / 目标 off-track
   - 📅 **周报/月报到期提醒**：周一~周三 → 查上周 folder 有没有 `W## 周报总结与分析.md`，没有就提醒「该跑 /weekly-review」；每月 1~5 号 → 查上月有没有 `M# 个人月度 Review.md`，没有就提醒「该跑 /monthly-review」。只提醒、不自动跑，跑过了不提。
4. **等你确认或调整** —— 不要跳过这步直接生成
5. **生成**：用 `500_Resources/Templates/personal/Calendar Template.md` 建今天的 `DD-MM-YYYY.md`（`300_Personal/Calendar/` 根目录），填好今日焦点 + 主线
6. **回报**：一行总结 +「今天随时跟我说『记一下』」

## Checklist

- [ ] 昨天的复盘/收割没有漏
- [ ] 主线是你确认过的，不是我自作主张
- [ ] 今天的 note 用的是 template 结构，`![[GOALS]]` 嵌入还在
