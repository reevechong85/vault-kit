---
name: monthly-review
description: 当你想做某个月的月度复盘时使用。基于 vault 内 300_Personal/Calendar/YYYY/M. Month/ 那个月所有周报 + 日记，产出一份「个人成长月报」。触发词包括 /monthly-review slash command、「帮我做 M# 月报」「本月总结」「这个月 review」「上个月 review」「做这个月的 monthly review」。此 Skill 不写文章草稿、不做周报（→ weekly-review）、不管记账。
---

# Monthly Review｜个人成长月报

> cwd = 你的 vault root。本文件所有路径都是相对路径，从 vault root 起算。

## 此 Skill 的边界

**负责：**
- 读取那个月 `300_Personal/Calendar/YYYY/M. Month/` 内所有周（W## folder）的周报
- 读取那个月所有日记（约 28-31 篇）做**跨周 pattern 分析**（这是月报最大的价值）
- 产出一份「个人成长月报」
- 跑完 GOALS 月度生命周期闭环（复盘当月 → 归档瘦身 → 陪定下月目标）

**不负责：**
- 不取代周报（必须先有 W## 周报才能跑月报）
- 不写文章草稿
- 不每天填日记（你自己填，AI 只做月度分析）

---

## 核心理念

月报跟周报最大的差异是 **「跨周 pattern」** —— 单看一周看不到的东西。

- 某个担忧 5 周都出现 → 这是 root cause 信号，不是偶发情绪
- 某件事每周都提但都没推进 → 拖延 pattern
- 某个 pattern 从周周出现变成偶尔出现 → 正在好转
- 月底才冒出来的新主题 → 月度新议题

把一个月的日记当成一条时间线来读，找出**重复、趋势、转折**。这是这个 skill 唯一不可替代的价值。

---

## 路径常数

```
$CALENDAR   = 300_Personal/Calendar
$TRACKER    = 300_Personal/_tracker
$TEMPLATE   = 500_Resources/Templates/personal
```

**月度 folder 命名规则**：在那个月的 month folder 内建立 `M# - <Month> Monthly Review/`（与 W## folder 同层）。

例：`300_Personal/Calendar/2026/4. April/M4 - April Monthly Review/`

**注意**：所有 Read/Write/Edit 工具调用都用**相对路径**（`300_Personal/Calendar/...`），因为 cwd 已经是 vault root。

---

## 触发方式

| 形式 | 行为 |
|------|------|
| `/monthly-review M4` | 处理 4 月 folder（自动找出当前年） |
| `/monthly-review` | 自动侦测「上一个月」folder |
| `/monthly-review 300_Personal/Calendar/2026/4. April` | 用完整相对路径指定 |
| 「帮我做 M# 月报」/「上个月 review」 | 自然语言触发，先问清楚要哪个月才继续 |

---

## Pipeline 执行步骤

### Step 1：定位 Month Folder + Pre-flight Check

- [ ] 解析参数，找出 target month folder 路径
- [ ] 用 `Glob 300_Personal/Calendar/YYYY/M. Month/W* *` 确认该月有 4-5 个 W## folder
- [ ] **验证每个 W## folder 都有 `W## 周报总结与分析.md`**
  - 如有缺，**停下来提示**：「W## 周报未完成 —— 请先跑 `/weekly-review W##` 补齐」
  - 列出缺的周数，让你决定是先补周报，还是用现有的继续（数据不全）

### Step 2：读取所有周报 + 日记

读取以下文件：
- 4-5 篇 `W## 周报总结与分析.md`（个人成长版）
- 所有日记（约 28-31 篇，路径在每个 W## folder 内 `DD-MM-YYYY.md`）

**重点抽取：**

| 来源 | 用途 |
|------|------|
| 周报「四大胜利」 | 月度成就 candidates |
| 周报「三个警惕模式」 | 跨周重复 pattern 识别 |
| 周报「三大洞察」 | 月度内在转变 signals |
| 月初/月末日记的「明天我要改变一件事」 | 对比月初的「我」 vs 月末的「我」 |

### Step 3：跨周 Pattern 识别（月报独有的价值）

**这是月报的核心。** 扫描全月日记，识别四类 pattern：

1. **重复出现 ≥3 次的主题**（例：「担心一个家人」5 周都出现 → root cause 信号）
2. **行动进度缓慢的事**（某事每周都提但都没推进 → 拖延 pattern）
3. **出现次数递减的事**（某 pattern 从周周出现变成偶尔出现 → 正在好转）
4. **新出现的主题**（之前没提过、月底开始出现 → 月度新议题）

写进月报的「跨周重复 Patterns」section。每个 pattern 要标明**哪几周出现** + 一句结论。

### Step 4：信号路由扫描（与 daily-tracker / weekly-review 同一套逻辑）

跨周读日记时，顺手做三类信号路由的「月度回顾」—— 这是好东西，保留：

- **想法 / 察觉 / 改进** → 应该已被收进某个想法档（[[察觉领悟]] · [[关系成长]] · [[工作管理]] · [[个人成长]] · [[家庭教育]]）。月报里点出本月哪个想法档积累最多、值得提炼成一条决策或目标
- **卡住 / 阻碍** → 应该在 `[[PROBLEMS]]`。月报里检查：哪些 OPEN 的卡跨了 ≥2 周还没解 → 升级建议
- **在 2-3 个方向间 wrestle / 刚做了决定** → 应该在 `[[决策日志]]`。月报里回看本月做过的关键决策，验证当时的判断对不对

> AI 触发提示：如果跨周读日记时发现某个明显的内在矛盾/反复纠结，经过 3+ 轮 framing 后本月才落地成决定 → 主动提议补一条进 `[[决策日志]]`。

<!-- 可选模块：默认关闭，安装时你选要不要开 -->
<!--
#### 可选：800_People 人物 CRM 月度汇总
跨周扫描时统计本月日记里反复出现的人（家人 / 同事 / 客户），按出现次数 + 情绪基调，
在月报里加一个「本月人际」小节，并链接到 `800_People/<人名>.md`（如文件存在）。
默认关闭 —— 只有你在安装时开启 People CRM 模块才执行。
-->

<!-- 可选模块：默认关闭，安装时你选要不要开 -->
<!--
#### 可选：矛盾整合雷达（月度版）
扫全月日记，找「内在两股力打架」的母题（例：想省钱 vs 想投资自己 / 想陪家人 vs 想拼工作），
在个人月报加一个「⚖️ 本月最大的内在张力」section。
默认关闭 —— 只有你在安装时开启矛盾整合模块才执行。
-->

<!-- 可选模块：默认关闭，安装时你选要不要开 -->
<!--
#### 可选：个人财务系统交叉引用
如果你有跑个人财务系统，月报可在「下月 Commitments」里交叉引用本月的财务复盘结论。
默认关闭 —— 只有你在安装时开启财务交叉引用才执行。
-->

### Step 5：建立月度 folder

```
mkdir 300_Personal/Calendar/YYYY/M. Month/M# - <Month> Monthly Review/
```

**注意**：用 Bash `mkdir`，不要用 Write 试图写到不存在的 folder。

### Step 6：产出个人成长月报

- [ ] Read `500_Resources/Templates/personal/月报-个人成长版.md` 作为骨架
- [ ] 写入 `300_Personal/Calendar/YYYY/M. Month/M# - <Month> Monthly Review/M# 个人月度 Review.md`

**填入内容：**

1. **教练视角总结**（intro blockquote）—— 一句话定义本月本质
2. **N 周能量曲线表**（每周的精力 / 专注 / 运动 / 主轴事件）
3. **整体曲线形状**（一句话 + 最高峰 / 最低谷 / 最有意义的转折）
4. **N 大成就（outcome 级）**—— 不是 task，是 outcome；可用「阶段表」呈现演进
5. **N 个重大内在转变**（月初 vs 月末对比，**直接引用日记原话**用 blockquote）
6. **跨周重复 Patterns**（每个 pattern 列出哪几周出现 + 结论）—— 月报核心
7. **N 个未解问题**（诚实列出 + 下月建议）
8. **🎯 月目标复盘**（见 Step 7，写在这里）
9. **下月 N 个 Commitments**（具体 + 可执行）
10. **一句话总结**（金句风格，bold）

### Step 7：GOALS 月度生命周期闭环（_tracker 整合）

月目标的完整生命周期在这一步闭环。这是月报跟 _tracker 之间唯一的、也是最重要的连接。

1. **复盘当月**：Read `300_Personal/_tracker/GOALS.md` 的当月目标 → 逐条判定 ✅ 达成 / 🟡 部分 / ❌ 没动，每条配实证（来自周报、日记原话）—— **不编数字、没实证就标「待盘点」**
2. **写进月报**：个人月报的「🎯 月目标复盘」section 放完整判定 + 每条「学到什么」
3. **归档瘦身**：当月目标从 `GOALS.md` **移除**（完整纪录已在月报，`GOALS.md` 里留一个 link `[[M# 个人月度 Review]]` 指向它）—— `GOALS.md` 会被每篇日记嵌入显示，必须保持精瘦
4. **陪定下月目标**（只给候选，你拍板）。给三个输入：
   - 年度目标进度对照 —— 哪里落后，下月该补什么
   - 上月 🟡/❌ 的目标 —— 逐条问：顺延？放弃？拆小？
   - `[[PROBLEMS]]` 里 OPEN 的卡 —— 哪些值得升级成月目标
5. **写入**：你确认后，新目标写入 `GOALS.md` 的当月区块 → 隔天起每篇日记的 `![[GOALS]]` 嵌入会自动显示新目标

> ⚠️ 拍板权在你。AI 只给候选 + reasoning，不替他决定下月目标。

### Step 8：互相链接 + 完成回报

月报底部要有 `## 🔗 相关文件` 区块：

```markdown
## 🔗 相关文件

### 本月周报
- [[W## 周报总结与分析]] × N

### _tracker
- [[GOALS]]（当月目标已归档，下月目标已写入）
- 涉及的 [[PROBLEMS]] / [[决策日志]] / 想法档

### 日记来源
- 本月约 N 篇日记
```

**完成回报格式：**

```
✅ /monthly-review M# 完成

📄 个人成长月报已建立到 M# - <Month> Monthly Review/ folder：
- [[M# 个人月度 Review]] —— 教练视角 + 跨周 patterns + 月目标复盘

📊 跨周 patterns 识别：
- 重复主题 N 个 / 好转中 N 个 / 月度新议题 N 个

🎯 月目标生命周期：
- 当月目标已复盘 + 归档（GOALS.md 已瘦身）
- 下月目标候选已准备好，等你拍板

下一步：
- 打开 [[M# 个人月度 Review]] review 教练分析 + 跨周 patterns
- 跟我确认下月目标，我帮你写进 GOALS.md
```

---

## Quick Reference

| 产出文件 | 路径 | 动作 |
|---------|------|------|
| 个人成长月报 | `300_Personal/Calendar/YYYY/M. Month/M# - <Month> Monthly Review/M# 个人月度 Review.md` | Write（整档新建，覆盖安全） |
| GOALS（瘦身 + 写下月） | `300_Personal/_tracker/GOALS.md` | Edit（移除当月、留 link、写下月） |

| Template | 路径 |
|----------|------|
| 个人成长版骨架 | `500_Resources/Templates/personal/月报-个人成长版.md` |

---

## Common Mistakes

| ❌ 错误 | ✅ 正确 |
|--------|--------|
| 月报跟周报内容雷同 | 月报必须有「跨周 patterns」这种周报看不到的东西 |
| pattern 只说「重复出现」没说哪几周 | 每个 pattern 要标明出现的周数 + 一句结论 |
| 月目标复盘编数字凑达成率 | 没实证就标「待盘点」，绝不编 |
| 复盘后忘了把当月目标从 GOALS.md 移除 | 必须归档瘦身，GOALS.md 被日记嵌入，要保持精瘦 |
| AI 直接替你定下月目标 | 只给候选 + reasoning，拍板权在你 |
| 链接到不存在的 W## 周报 | 链接前确认文件存在 |
| 月报里直接引用别人的具体名字 | 个人月报是私人的，别人统称「家人/同事/客户」即可 |

---

## Output Verification Checklist

执行完毕前对照：

- [ ] `M# - <Month> Monthly Review/` folder 已建立
- [ ] 个人成长月报已写入该 folder
- [ ] 「跨周重复 Patterns」section 存在且每个 pattern 标了周数
- [ ] 「🎯 月目标复盘」section 存在且每条配实证（无实证标「待盘点」）
- [ ] 当月目标已从 `GOALS.md` 移除，并留 link 指向月报
- [ ] 下月目标候选已给出，等你拍板（未自作主张写入）
- [ ] 月报底部有 `## 🔗 相关文件` 区块
- [ ] 所有 `[[W## 周报...]]` 链接都对应真实存在的文件
- [ ] 你收到完成回报，含「下一步」提示

---

## 与 weekly-review 的关系

| 比较 | weekly-review | monthly-review |
|------|---------------|----------------|
| 范围 | 7 篇日记 | 28-31 篇日记 + 4-5 篇周报 |
| 输出 | 1 个个人成长周报 | 1 个个人成长月报 |
| Pattern 识别 | 单周警惕模式 | **跨周 patterns**（月报核心价值）|
| GOALS 整合 | 周进度打点（不归档） | **月度生命周期闭环**（复盘 + 归档 + 定下月）|
| 触发频率 | 每周日 / 周一 | 每月初 |
