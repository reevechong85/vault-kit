---
description: 产出某一周的「个人成长周报」—— 读那一周的 7 篇日记，出个人反思（数据/趋势/胜利/洞察/警惕模式/下周建议/一句话）+ GOALS 周进度对照。用法：/weekly-review W17 | /weekly-review | /weekly-review <完整相对路径>
---

# /weekly-review — 个人成长周报生成

先自动触发 `weekly-review` skill 读取执行流程、路径常数、信号路由策略。

> **注意：cwd = 你的 vault root**，所有路径都是相对路径（`300_Personal/Calendar/...`、`300_Personal/_tracker/...`）。

## 解析参数

你会用以下三种方式调用：

| 形式 | 行为 |
|------|------|
| `/weekly-review W17` | 处理 W17 folder（自动找出当前年/月） |
| `/weekly-review`（无参数）| 自动侦测「上一周」folder（根据今天日期） |
| `/weekly-review 300_Personal/Calendar/2026/4. April/W16 13 to 19` | 用完整相对路径指定 |

### 参数解析 Step

**Step 1**：如果参数是 `W##` 格式 → 用 `Bash: date +%Y` + `date +%m` 取当年/当月，再用 `Glob 300_Personal/Calendar/<YYYY>/*/W## *` 找出真正的 folder（避开月份名拼写不一致的问题）。

**Step 2**：如果无参数：
- 用 `Bash: date +%u` 取得今天星期几（1=Mon, 7=Sun）
- 算出上周一到上周日的日期范围
- 用 `Glob 300_Personal/Calendar/*/*/W* *` 列出所有 week folder，找日期范围匹配的那个

**Step 3**：如果参数是完整相对路径 → 直接验证 folder 存在

**Step 4**：如果都找不到 → 列出最近 4 周 folder 让你选

---

## 执行步骤

完整步骤见 `weekly-review` skill 的「Pipeline 执行步骤」（Step 1-7）。

简述：

1. **定位 Week Folder**
2. **读取 7 篇日记**（💭 意识流 / ⏰ Today Action / 📝 间歇式笔记 / 🔁 复盘 / 「明天我要改变一件事」）
3. **产出个人成长周报** → 用 `500_Resources/Templates/personal/周报-个人成长版.md` 骨架，写入 `W## 周报总结与分析.md`
4. **GOALS 周进度对照** → Read `300_Personal/_tracker/GOALS.md`，按本周实证打点，周报里加「🎯 目标对照」小节
5. **三类信号路由** → 想法→想法档 / 卡住→PROBLEMS / 纠结或决定→决策日志；顺手补收空的复盘区进 TASKS / PROBLEMS
6. **收尾** → 周报底部加 `## 🔗 相关文件`
7. **完成回报**（含「下一步」提示）

---

## 输出 Checklist

执行完毕前确认：

- [ ] 周报文件已写入
- [ ] 七个区块都在（数据概览 / 趋势 / 胜利 / 洞察 / 警惕模式 / 下周建议 / 一句话）
- [ ] 至少引用了 2-3 句日记原话（blockquote）
- [ ] 有「🎯 目标对照」小节，GOALS.md 已按实证打点
- [ ] 底部有 `## 🔗 相关文件` 区块
- [ ] 你收到完成回报

---

## 错误处理 Fallback

- Folder 找不到 → 列出最近 4 周的 folder 候选给你选
- Template 不存在 → 用 skill 里的「输出结构」自己搭骨架，照常产出
- 7 篇日记不足（例如只有 5 篇）→ 仍继续，但在报告开头标注「本周只有 N 篇日记」
- 写入失败 → 告诉你，**不要删除任何已存在的文件**
