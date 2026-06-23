# AgentSkill.work 上架申请模板 · requirement-clarifier

> 编制日期：2026-06-23
> 状态：申请模板,等推送 GitHub 后再提交
> 平台：AgentSkill.work (https://agentskill.work)

---

## 1. 申请入口

- **AgentSkill.work 提交入口**：https://agentskill.work/submit
- **API 提交**：https://agentskill.work/api/skills

## 2. 两种提交方式

### 方式 A：Web 表单（推荐,适合个人）

1. 打开 https://agentskill.work/submit
2. 填写 4 个字段：
   - **Skill name**：`requirement-clarifier`
   - **GitHub URL**：`https://github.com/yingzhengzhang06-sys/requirement-clarifier`
   - **Description**（150 字内）：见下方描述段
   - **Tags**：`triage, methodology, chinese-native, productivity, clarification`
3. 提交,等审核

### 方式 B：API 提交（适合自动化）

```bash
curl -X POST https://agentskill.work/api/skills \
  -H "Content-Type: application/json" \
  -d '{
    "name": "requirement-clarifier",
    "github_url": "https://github.com/yingzhengzhang06-sys/requirement-clarifier",
    "description": "Three-mode triage station for ambiguous requests (growme + change + improve). Native Chinese scenarios, cross-runtime neutral.",
    "tags": ["triage", "methodology", "chinese-native", "productivity", "clarification"],
    "version": "3.0.0",
    "license": "MIT"
  }'
```

---

## 3. 描述段（150 字内）

```
三模式分诊台:把模糊需求变成可执行方案。三个子模式:growme(需求澄清)、change(任务分诊)、improve(结构优化)。中文场景原生,跨 runtime(Claude Code/Codex/OpenCode/OpenClaw/Hermes)兼容。30+ skill 路由表公开资产。MIT 协议。
```

---

## 4. tags 建议

- `triage`（任务分诊）
- `methodology`（方法论）
- `chinese-native`（中文场景原生）
- `productivity`（生产效率）
- `clarification`（需求澄清）
- `suite`（套件形态）
- `router`（路由器）
- `cross-runtime`（跨 runtime）

---

## 5. 提交后必校验

| 校验项 | 命令 | 预期 |
|---|---|---|
| API 返回 | `curl https://agentskill.work/api/skills?limit=5&sort=stars` | 列表可见 |
| 页面可访问 | 浏览器打开 | skill 详情页完整 |
| 标签正确 | 详情页 | 8 个标签都显示 |
| stars 计数 | 详情页 | 0（初始） |

---

## 6. 风险点

- **AgentSkill.work 是小社区站**：用户基数小,可能不被索引
- **审核 SLA 不明**：可能 1-3 天也可能 1 周
- **重复提交风险**：如果 API 提交失败但实际已生效,可能产生重复

---

## 7. 时间表

| 阶段 | 时间 | 动作 |
|---|---|---|
| 准备 | 2026-06-23 | 模板填写,推送 GitHub |
| Web 表单提交 | 2026-06-27+ | 提交申请 |
| 审核 | 1-7 天 | 等审核 |
| 上线 | 审核通过 | 出现在 https://agentskill.work |
