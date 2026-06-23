# ClawHub 上架申请模板 · requirement-clarifier

> 编制日期：2026-06-23
> 状态：申请模板,等推送 GitHub 后再提交
> 平台：ClawHub (https://clawhub.ai)

---

## 1. 申请入口

- **ClawHub 发布者后台**：https://clawhub.ai/publisher
- **或者 GitHub Issue**：https://github.com/clawhub-ai/clawhub/issues/new

## 2. 申请信息填写

### Skill 基本信息

| 字段 | 填写内容 |
|---|---|
| **Skill 名** | `requirement-clarifier` |
| **显示名** | Requirement Clarifier · 三模式分诊台 |
| **一句话描述** | Three-mode triage station for ambiguous requests (growme + change + improve) — 中文场景原生,跨 runtime 中性 |
| **GitHub 仓库** | https://github.com/yingzhengzhang06-sys/requirement-clarifier |
| **安装命令** | `npx skills add yingzhengzhang06-sys/requirement-clarifier` |
| **License** | MIT |
| **首发版本** | v3.0.0 |

### 分类标签

- `productivity`（生产效率）
- `methodology`（方法论）
- `triage`（任务分诊）
- `clarification`（需求澄清）
- `chinese-native`（中文场景原生）

### 触发词（5-8 个,直接给 ClawHub）

```
帮我想想
帮我分诊
怎么优化
我有个想法
先做哪个
帮我看看
审查一下
需求不明确
```

### 描述段（150-200 字）

```
三模式分诊台:把模糊需求变成可执行方案。

适用:
- 技能设计、内容策划、业务判断、课程设计、需求文档写不清楚
- 任务一摞不知从哪下手
- 方案是否最优不确定

不适用:
- 信息已完全清楚可直接执行
- 单个明确小问题

三个子模式:
1. growme-mode:把模糊想法变成需求规格
2. change-mode:把任务堆变成带路由的执行计划
3. improve-mode:把现成方案变成可改进清单

跨 runtime 兼容:Claude Code / Codex / OpenCode / OpenClaw / Hermes
```

---

## 3. 提交后必校验

| 校验项 | 命令 | 预期 |
|---|---|---|
| ClawHub 页面可访问 | 浏览器打开 `https://clawhub.ai/yingzhengzhang06-sys/requirement-clarifier` | 200 状态,内容完整 |
| 一行安装命令可跑 | `npx skills add yingzhengzhang06-sys/requirement-clarifier` | 成功 |
| 描述段含触发词 | grep 命令 | ≥ 5 个 |
| 标签正确 | 页面标签栏 | 5 个标签都显示 |

---

## 4. 上架时间表

| 阶段 | 时间 | 动作 |
|---|---|---|
| 准备 | 2026-06-23 | 模板填写,推送 GitHub |
| 提交 | 2026-06-27+ | 提交 ClawHub 申请 |
| 审核 | 1-3 天 | 等 ClawHub 审核 |
| 上线 | 审核通过 | 自动上线,可被其他人安装 |

---

## 5. 风险点

- **ClawHub 上 npm 包名冲突**：`requirement-clarifier` 必须先在 npm 上注册,否则 `npx skills add` 失败
- **审核时间不确定**：ClawHub 公开审核 SLA 不明,可能 1-3 天也可能 1 周
- **版本绑定**：发版后 v3.0.0 即"公开快照",后续改动走 SemVer

---

## 6. 申请模板（直接复制粘贴到 ClawHub 后台）

```
Skill 名: requirement-clarifier
GitHub: https://github.com/yingzhengzhang06-sys/requirement-clarifier
版本: v3.0.0
License: MIT
一句话描述: Three-mode triage station for ambiguous requests (growme + change + improve)
分类: productivity, methodology, triage, clarification, chinese-native
触发词: 帮我想想, 帮我分诊, 怎么优化, 我有个想法, 先做哪个, 帮我看看, 审查一下, 需求不明确
正文描述: [上面"描述段"内容]
```
