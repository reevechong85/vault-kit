# Vault-Kit — AI 知识库启动包

> 在你自己的电脑上，建立一个「AI 帮你打理的知识库」—— 一套清晰的文件架构 + 几个能直接用的 AI skill + 一个把你现有文件归类进来的迁移命令。
> 完全独立：你自己的 git、自己的 iCloud，碰不到别人的数据。

---

## 这是什么

Vault-Kit 是一个**模板**。装好之后你会有一个 Obsidian vault（其实就是一个文件夹），里面：

- 📁 **一套架构** —— 公司 / 个人 / 知识 / 项目 / 运营… 分门别类，AI 知道东西该放哪
- 🤖 **4 个能用的 AI skill**：
  - `daily-tracker` —— 每日目标 / 任务 / 问题追踪（早上 `/day-start` 规划、晚上 `/day-end` 复盘；`/day-start` 还会在周一/月初**提醒你该跑周报/月报了**）
  - `wiki-ingest` —— 把文章 / 笔记 / 链接「嚼一遍」存成知识页
  - `weekly-review` / `monthly-review` —— 读你的日记 → 自动出周报 / 月报
- 🔧 **安装器** —— 一条命令建好整个架构
- 📦 **迁移命令** —— 让 AI 把你电脑现有的散乱文件，分类搬进新架构

---

## 怎么装（最简单：让 AI 帮你装）

1. 把这个 repo 的链接，贴给你的 Claude Code
2. 说一句：「**帮我装这个 vault-kit**」
3. 它会自己 clone、读 `AI-SETUP.md`（给 AI 看的安装剧本）、然后自驱动跑完

全程**只会停下来问你 2 件事**：
- ① vault 要装在哪（默认 `~/Documents/<你的名字>-OS`）
- ② 迁移时，确认分类方案对不对

---

## 怎么装（手动）

```bash
git clone <这个 repo 的链接> vault-kit
cd vault-kit
bash setup.sh
```

照提示走即可。

---

## 装完之后

- 在 vault 文件夹里开 Claude Code（或 Codex），它会自动读到架构规则 + skill
- 想把旧文件搬进来 → 跟 AI 说 `/migrate-my-files <你的某个文件夹>`
- 想每天用 → 早上 `/day-start`，晚上 `/day-end`
- 先填一下 `000_Agent/PERSONAL.md`（告诉 AI 你是谁），它才好帮你

---

## 安全

- 🔒 迁移是 **copy（复制）不是 move** —— 你的原文件原封不动，验证 OK 了你自己删
- 🔒 `300_Personal/`（个人区）**默认不进 git** —— 私密内容不会被推上去
- 🔒 你的 vault **完全独立** —— 自己的 git repo、自己的 iCloud，跟模板来源、跟其他人都不连
