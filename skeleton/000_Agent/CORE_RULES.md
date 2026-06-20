# CORE_RULES — Vault 协议层

> 这份文件被 vault 根目录 3 个 symlink 引用：`CLAUDE.md` / `AGENTS.md` / `GEMINI.md` → 这里。
> **进这个 vault 工作时加载。** 个人身份 / 语言 / 协作偏好 → 见 `000_Agent/PERSONAL.md`。

**Last updated**: <安装日期>

---

## 0. Git 纪律

- 这个 vault 是你自己的私有 repo。做完一段工作 → `git add -A && git commit` →（接了远端就）`git push`
- ❌ 不 commit 秘密（`.env` / `*.credentials.json` / API key / token）
- ❌ 不 commit `300_Personal/`（`.gitignore` 已挡 —— 个人区私密）
- ❌ 不 force push

---

## 1. Vault Structure（高层）

```
<vault>/
├── 000_Agent/        AI 大脑（skills / commands / memory / 规则）
├── 200_Company/      公司治理（如果你有公司）
├── 300_Personal/     个人（永远不分享、不进 git）
├── 400_Knowledge/    学习 / 知识 / wiki
├── 500_Resources/    Templates / References / Prompts
├── 600_Projects/     一次性项目（有起讫）
├── 700_Operations/   日常运作 pipeline（持续）
├── 800_People/       人 / 联系人
├── 900_Lab/          实验室 + Archive
└── 9999_Manual/      系统说明
```

---

## 2. Read Order（进项目时）

1. `00 System/AI-CONTEXT.md` ← 项目级 AI 协议（必读）
2. `00 System/_current-status.md` ← 现在做到哪
3. `00 System/_ai-feedback.md` ← 你之前学到的偏好
4. `02 Plan/decisions.md` ← 硬性约束
5. 然后开工

---

## 3. Update Cadence（Session 结束写什么）

| 触发 | 写哪 |
|---|---|
| 每个 session 结束 | append `<项目>/00 System/_changelog.md` |
| 用户纠正你做法 | `<项目>/00 System/_ai-feedback.md` |
| 大决策锁定 | `<项目>/02 Plan/decisions.md` |
| Status 变化 | update `<项目>/00 System/_current-status.md` |
| 加 / 删 / 改 skill · 命令 | 同步更新 `000_Agent/AI-INDEX.md`（或跑 `/sync-index`）|

---

## 4. NEVER / ALWAYS

### NEVER
- ❌ 不动 `900_Lab/Archive/` 除非用户明确要
- ❌ 不做 destructive 操作（`rm` / `git reset --hard`）未经用户确认
- ❌ 不外流 `300_Personal/` 内容

### ALWAYS
- ✅ 进项目先读 `AI-CONTEXT.md` 才开工
- ✅ Session 结束 append `_changelog.md`
- ✅ 用户纠正你 → write `_ai-feedback.md`

---

## 5. Trust the Files

每个 AI tool 有自己的 session state，但 **vault 内的 markdown file 是所有 tool 共享的唯一真相**。
你的 internal memory 跟 vault file 矛盾 → **以 file 为准**。

---

## 6. Vault = 活的知识库

这个 vault 是 AI 维护的活 wiki：
- 你（用户）喂料 + 定方向 + 拍板；AI 整理 + 综合 + 记录
- 综合页写 `400_Knowledge/_wiki/`；你的原始笔记 AI 只读不改
- 详见 `000_Agent/LLM-WIKI.md`
