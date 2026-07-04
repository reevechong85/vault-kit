# AI-INDEX — 你的 AI 装备总览

> 一眼看全你有哪些 skill / 命令、各自干嘛、在哪。
> ⚠️ 命令藏在 `.claude/`（点开头文件夹，Obsidian 不显示）—— 要改直接跟 AI 说。
>
> **Last updated**: <安装日期>

---

## 🤖 Skills

| skill | 干嘛 |
|---|---|
| `daily-tracker` | 每日目标 / 任务 / 问题追踪（入口 `/day-start` `/day-end` + 随口说「记一下」）|
| `wiki-ingest` | 把材料（文章 / 笔记 / 链接）嚼一遍存成知识页 |
| `weekly-review` | 读一周日记 → 个人周报（数据 / 收获 / pattern / 下周建议）|
| `monthly-review` | 读一月日记 → 个人月报（跨周 pattern + 项目盘点）|
| `new-project` | 一键新建标准项目（8 层骨架 + 填好起点），打 `/new-project <名字>` 或说「开个新项目」触发 |

---

## ⌨️ 命令（在对话打 `/` 触发）

| 命令 | 干嘛 |
|---|---|
| `/day-start` | 早上：规划今日主线 + 生成 daily note |
| `/day-end` | 晚上：陪复盘 + 同步目标/任务/问题 |
| `/weekly-review` · `/monthly-review` | 周报 / 月报 |
| `/new-project <名字>` | 一键新建标准项目（skill 版，见上表）|
| `/migrate-my-files <文件夹>` | 把现有文件分类搬进架构 |
| `/sync-index` | 刷新这份 AI-INDEX |

---

## 📍 位置 + 怎么加新的

| 类型 | 位置 | 加新的 |
|---|---|---|
| skill | `000_Agent/skills/<名>/SKILL.md` | 跟 AI 说「做个 XX skill」|
| 命令 | `000_Agent/.claude/commands/<名>.md` | 跟 AI 说 |

> `000_Agent/skills/` 同时 symlink 给 Claude + Codex —— 放一份，两个 AI 都能用。
> 加 / 删 skill 时同步更新这份 INDEX（或跑 `/sync-index`）。
