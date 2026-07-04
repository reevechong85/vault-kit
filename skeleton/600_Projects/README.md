# 600_Projects — 项目

有起讫的项目。用 `/new-project <名字>` 建标准 8 层骨架（从 `500_Resources/Templates/0. File Template/`）。

## AI 读取顺序

AI 进任何项目，先读 `00 System/AI-CONTEXT.md` —— 它开头的「Read First」清单是**唯一权威顺序**，这里不另存一份。

## ENV Standard（密钥怎么放）

- 每个项目一个 `.env`（真实密钥，已被 .gitignore 挡住，永不进 git）
- `.env.example` = 清单，只写「需要哪些 key 名」不写真实值，可以进 git
- 用法：`cp .env.example .env`，真实值只填在 `.env`
- 任何文档 / 聊天 / 截图里永远不出现真实密钥
