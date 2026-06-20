---
description: 早上 2 分钟 —— 补收昨天 + 从目标/任务给今日主线建议 + 生成今天的 daily note
---

# /day-start

触发 `daily-tracker` skill 的早晨流程。规则以 `300_Personal/_tracker/AI-CONTEXT.md` 为准。

速查：
1. 找昨天的 daily note；昨天复盘若空 → 先补收割
2. 读 `300_Personal/_tracker/` 的 GOALS / TASKS / PROBLEMS
3. 输出「今日建议」：主线 3 件 + 提醒（顺延任务 / 等回应 / 目标警示）
4. 用户确认后 → 用 `500_Resources/Templates/personal/Calendar Template.md` 生成今天的 note
5. ⚠️ 只建议、不替用户决定优先级
