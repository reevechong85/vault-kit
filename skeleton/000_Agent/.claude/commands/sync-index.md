---
description: 重扫所有 skill / 命令，重新生成 000_Agent/AI-INDEX.md
---

# /sync-index

刷新 `000_Agent/AI-INDEX.md`，让它跟实际的 skill / 命令对上。

## 流程

1. `ls 000_Agent/skills/` → 每个 skill 读 `SKILL.md` 的 `description`，得「skill → 干嘛」
2. `ls 000_Agent/.claude/commands/` → 每个命令读 `description`，得「命令 → 干嘛」
3. 重写 `000_Agent/AI-INDEX.md` 的 Skills 表 + 命令表（保留「位置 + 怎么加新的」段）
4. 更新 `Last updated` 日期
5. 回报：现在有几个 skill / 几个命令，跟上次比多 / 少了什么
