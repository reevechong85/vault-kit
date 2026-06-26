---
description: 为本月/指定月产出一份个人成长月报（跨周 pattern + 月目标生命周期闭环）。用法：/monthly-review M4 | /monthly-review | /monthly-review <相对路径>
---

# /monthly-review — 个人成长月报生成

> cwd = 你的 vault root。所有路径都是相对路径。

先自动触发 `monthly-review` skill，读取执行流程、路径常数、跨周 pattern 逻辑、GOALS 月度生命周期闭环规则。

## 解析参数

你会以以下三种方式调用：

| 形式 | 行为 |
|------|------|
| `/monthly-review M4` | 处理 4 月（自动找出当前年份） |
| `/monthly-review`（无参数）| 自动侦测「上一个月」folder（根据今天日期） |
| `/monthly-review 300_Personal/Calendar/2026/4. April` | 用完整相对路径指定 |

### 参数解析 Step

**Step 1**：如果参数是 `M#` 格式（M1-M12）→ 用 `Bash: date +%Y` 取当年，组合：
```
300_Personal/Calendar/<YYYY>/<#>. <Month>/
```
用 `Glob 300_Personal/Calendar/<YYYY>/<#>. *` 找出真正的 folder（避开 Month 名拼错问题）。

**Step 2**：如果无参数：
- 用 `Bash: date +%Y-%m-01` 取得本月第 1 天
- 上个月 = 本月 -1（注意处理 1 月 → 上年 12 月的边界）
- 用 `Glob 300_Personal/Calendar/*/*. *` 列出所有 month folder，找对应的

**Step 3**：如果参数是完整相对路径 → 直接验证 folder 存在

**Step 4**：如果都找不到 → 列出最近 3 个月 folder 让你选

---

## 执行步骤

完整步骤请见 `monthly-review` skill 的「Pipeline 执行步骤」（Step 1-8）。

简述：

1. **定位 Month Folder + 确认 W## 周报齐全**（如不齐全，提示先跑 `/weekly-review`）
2. **读取所有 W## 周报**（个人成长版 × 4-5）**+ 全月日记**（约 30 篇）
3. **跨周 pattern 识别**（重复 / 缓慢 / 好转 / 新议题）—— 月报核心价值
4. **信号路由月度回顾**（想法档 / PROBLEMS / 决策日志）
5. **建立 `M# - <Month> Monthly Review/` folder**（用 Bash `mkdir`）
6. **产出个人成长月报** → 用 `500_Resources/Templates/personal/月报-个人成长版.md` 骨架，写入 `M# 个人月度 Review.md`
7. **GOALS 月度生命周期闭环** → 复盘当月 + 归档瘦身 GOALS.md + 陪定下月目标（你拍板）
8. **链接 + 完成回报**

---

## 输出 Checklist

执行完毕前确认：

- [ ] 个人成长月报已写入 `M# - <Month> Monthly Review/` folder
- [ ] 「跨周重复 Patterns」section 存在且每个 pattern 标了周数
- [ ] 「🎯 月目标复盘」section 存在且每条配实证（无实证标「待盘点」）
- [ ] 当月目标已从 `GOALS.md` 移除并留 link，下月目标候选已给出（等你拍板）
- [ ] 月报底部有 `## 🔗 相关文件` 区块
- [ ] 所有 `[[W## 周报...]]` 链接都对应真实存在的文件
- [ ] 你收到完成回报（含建议 + 下一步提示）

---

## 错误处理 Fallback

- Folder 找不到 → 列出最近 3 个月 folder 候选给你选
- W## 周报不齐全 → 提示你「先跑缺的 weekly-review」并列出缺的周数
- Template 不存在 → 提示你「请先建立 template 或让我帮你建立」并停止
- 拉不到足够日记（某周缺日记）→ 照样跑，但在月报里标注「该周数据不全」，**不杜撰**
- 写入失败 → 告诉你，**不要删除任何已存在的文件**
- GOALS.md 不存在 → 跳过 Step 7 的归档/写入，提示你「_tracker 未初始化，月目标闭环已跳过」
