# My-OS — 个人 AI 知识库

> 用 Vault-Kit 生成。这是一个 AI 帮你打理的 Obsidian vault。
> 在这个文件夹里开 Claude Code（或 Codex），它会自动读到规则 + skill。

## 结构

| 区 | 放什么 |
|---|---|
| `000_Agent/` | AI 大脑：规则（CORE_RULES / PERSONAL）、skill、命令、记忆、AI-INDEX |
| `200_Company/` | 公司治理（如果你有公司）|
| `300_Personal/` | 个人 🔒 私密、不进 git（追踪层 `_tracker` + 日历 `Calendar`）|
| `400_Knowledge/` | 学习 / 知识 / wiki 综合页 |
| `500_Resources/` | 模板 / 参考 / prompts |
| `600_Projects/` | 一次性项目（有起讫，8 层结构）|
| `700_Operations/` | 持续的日常运作 pipeline |
| `800_People/` | 人 / 联系人 |
| `900_Lab/` | 实验 + Archive |
| `9999_Manual/` | 系统说明 |

## 开始用
1. 填 `000_Agent/PERSONAL.md`（告诉 AI 你是谁）⭐
2. 早上 `/day-start`，晚上 `/day-end`
3. 看全部装备：`000_Agent/AI-INDEX.md`
4. 搬旧文件进来：`/migrate-my-files <文件夹>`
5. 新项目：`/new-project <名字>`
