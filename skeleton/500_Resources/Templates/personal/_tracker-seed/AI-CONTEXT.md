# AI-CONTEXT — 个人追踪层规则（所有 AI 必读）

> `300_Personal/_tracker/` = 你的目标 / 任务 / 问题追踪层。
> **Last updated**: <安装日期>

## 1. 文件分工

| 文件 | 角色 | 谁写 |
|---|---|---|
| GOALS.md | 目标唯一源头（年 + 月）。daily note 可用 `![[GOALS]]` 嵌入 | AI 打点进度；你说一句即改 |
| TASKS.md | 跨天任务池（主线候选 / 待排程 / 等回应 / 归档） | AI 搬运为主；你手写也行 |
| PROBLEMS.md | 问题卡 —— 实际痛点 / 阻碍 / 矛盾，追到 solved | AI 立卡为主；你手写也行 |
| 想法池.md | 灵感 / 察觉 / 改进想法（想法 ≠ 问题） | AI 立卡为主；你手写也行 |

## 2. 触发入口

### /day-start（早上，目标 2 分钟）
1. 找昨天的 daily note（先看 Calendar 根目录，再 Glob 周 folder）
2. 昨天复盘若空 → 先补收割，简短跟你确认
3. 顺手把 Calendar 根目录旧日记归档进 `Calendar/<YYYY>/<M>. <Month>/W## - DD to DD/`
4. 读 GOALS + TASKS + PROBLEMS → 输出建议：今日主线 3 件 + 提醒（顺延 ≥2 天的任务 ⚠️ / 等回应 / 目标 off-track）
5. 你确认后 → 用 `500_Resources/Templates/personal/Calendar Template.md` 生成今天的 note
6. ⚠️ 只建议、不决定 —— 主线你说了算

### /day-end（晚上，目标 5 分钟）
1. 读今天整篇 daily note。**收割范围 = 全文**（意识流 + Today Action + Capture + 间歇式笔记）
2. 陪你复盘，问题一次列完：没完成的怎么办（顺延 / 放弃 / 拆小）？哪些想法立卡？今天最好的决定？明天改变一件事？
3. 填复盘区（**append，不覆盖** 你写的）
4. 同步：未完成 → TASKS（保留首记日期、标顺延天数）；完成 → TASKS 归档；新想法 → 想法池；新问题 → PROBLEMS；目标有实证进展 → GOALS 打点
5. 回报一行摘要

### 随口说（任何对话）
- 「记一下 / 加任务」→ TASKS
- 「这个解决了」→ PROBLEMS 关卡（补解法）或 TASKS 打勾归档
- 「改目标 / 目标加一条」→ GOALS
- 「我有个想法 / 我察觉到」→ 想法池
- ⚠️ 想法 ≠ 问题：「想到 idea」→ 想法池；「卡住了 / 有阻碍」→ PROBLEMS
- 写完回一行确认，让你知道东西去了哪

## 3. 容错
- 忘了 /day-end → 次日 /day-start 自动补收割
- 连续几天没跑 → weekly-review 批量补收（它读整周日记）
- 文件被你手动改了格式 → 照样读，看不懂的问，不擅自重排

## 4. NEVER / ALWAYS
- ❌ NEVER 删除 / 覆盖你手写的内容 —— 一律 append / 搬运
- ❌ NEVER 替你决定优先级 —— 只建议
- ❌ NEVER 编造进度数字 —— 没实证标「待盘点」
- ❌ NEVER 外流本区 —— 300_Personal 全区私密
- ✅ ALWAYS 搬运任务保留首记日期，顺延 ≥2 天标 ⚠️
- ✅ ALWAYS 写入后回一行确认

## 5. 跟其他系统的关系
- weekly-review：读 GOALS 打周进度 + 周报「目标对照」 + 补收漏掉的 daily
- monthly-review：月目标复盘闭环 → 旧目标归档 → 陪你定下月目标
