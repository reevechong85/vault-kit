# AI-SETUP — Vault-Kit 安装剧本（给 AI 执行）

> 你（AI）正在帮一个用户安装 Vault-Kit。**照这份剧本一步步执行。**
> 这份是给 AI 看的执行说明；给人看的是 `README.md`。
>
> 核心原则：**复制不移动、不碰用户原文件、个人区不进 git、只在 2 个点停下来问用户。**

---

## 这是什么

Vault-Kit = 一个可复制的 AI 知识库（Obsidian vault）启动包。你的任务：把 `skeleton/`（空架构 + 通用 skill）安装成用户自己的、独立的 vault，然后（可选）帮他把现有文件迁移进来。

---

## 前置检查

确认你的 cwd 在 clone 下来的 `vault-kit/` 目录里（能看到 `skeleton/`、`setup.sh`、本文件）。
- 看不到 → 先 `git clone <repo>` 再 `cd vault-kit`。

---

## Step 1 — 问用户：vault 装在哪？🛑 第 1 个停下点

给用户**几个选项**选（不是只丢一个默认）。`<名字>` 用他的名字（如 Wilson → `Wilson-OS`）：

- **A) 本地简单**：`~/Documents/<名字>-OS`
- **B) Obsidian + iCloud 同步**：`~/Library/Mobile Documents/iCloud~md~obsidian/Documents/<名字>-OS`
  —— 他用 Obsidian 且开了 iCloud 就选这个：装好在 Obsidian「Open folder as vault」直接打开 + 多设备同步
- **C) 自己指定一个路径**

- 选定后记为 `$VAULT`，传给安装器：`bash setup.sh "$VAULT"`
- ⚠️ 如果 `$VAULT` 已存在且非空 → 停，叫他换个空位置（**绝不覆盖**他现有文件夹）

---

## Step 2 — 跑安装器

```bash
bash setup.sh "$VAULT"
```

`setup.sh` 会：把 `skeleton/` 复制到 `$VAULT` → 建 vault 根目录的 AI 规则 symlink → `git init` → 建 skill / 命令 symlink（`~/.claude`、`~/.codex`）→ 自检并打印结果。

跑完读它的输出，确认每一步 ✅。有 ❌ → 按它的提示修，别硬往下走。

---

## Step 3 — 让用户填身份

vault 里有**空模板**要用户填，AI 才知道「他是谁 / 他公司是什么」：

1. `$VAULT/000_Agent/PERSONAL.md` —— 个人层（名字 / 角色 / 语言 / 协作偏好）⭐ 最重要
2. `$VAULT/000_Agent/CORE_RULES.md` —— vault 协议层（大多不用改，看一眼即可）
3. `$VAULT/200_Company/` —— 如果他有公司，引导他写公司基本信息；没有就留空

做法：把模板里的 `<...>` 占位**一次列完问用户**（让他一次答），填进去。他没空填也行，标「待填」，能用再回来补。

---

## Step 4 — 迁移现有文件（可选）🛑 第 2 个停下点

问用户：「要不要把你电脑现有的文件搬进来？要的话，给我**一个**文件夹路径。」

要 → 执行 `$VAULT/000_Agent/.claude/commands/migrate-my-files.md` 的流程：
- 你扫那**一个**目录 → 按内容 / 文件名分类 → 出「分类方案」给用户过目
- 🛑 用户确认 / 调整后，才动手
- **copy 不 move**，原文件保留
- 报告搬了什么 + 更新各区 index

不要 → 跳过，告诉他以后随时可以 `/migrate-my-files`。

---

## Step 5 — 收尾自检 + 回报

1. 确认 `$VAULT` 下 10 个区文件夹都在（`000_Agent` … `9999_Manual`）
2. 确认 4 个 skill 在 `$VAULT/000_Agent/skills/`
3. 确认 `300_Personal/` 被 git 忽略（`git -C "$VAULT" check-ignore 300_Personal` 应有输出）
4. 给用户一句话回报 + 下一步：
   - 「装好了 ✅。在 `$VAULT` 里开 Claude Code，先填 `000_Agent/PERSONAL.md`，然后早上 `/day-start`、晚上 `/day-end` 开始用。」

---

## 红线（任何时候都不破）

- ❌ 不覆盖用户任何现有文件夹 / 文件
- ❌ 迁移只 copy，绝不 move / delete 原文件
- ❌ 不把 `300_Personal/` 加进 git
- ❌ 只在 Step 1（vault 位置）和 Step 4（迁移确认）停下问用户，其余自驱动跑完
- ✅ 每步有输出就读、确认 ✅ 再往下
