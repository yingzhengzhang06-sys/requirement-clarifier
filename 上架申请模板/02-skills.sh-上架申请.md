# skills.sh 上架申请模板 · requirement-clarifier

> 编制日期：2026-06-23
> 状态：申请模板,等推送 GitHub 后再提交
> 平台：skills.sh (Vercel Labs Agent Skills 索引)

---

## 1. 申请入口

- **skills.sh 仓库**：https://github.com/vercel-labs/agent-skills
- **PR 方式**：Fork → 添加 skill → 提 PR
- **目录约定**：`skills/<skill-name>/SKILL.md` + `skills/<skill-name>/README.md`

## 2. 申请流程

### Step 1：Fork 仓库

```bash
gh repo fork vercel-labs/agent-skills --clone
```

### Step 2：添加你的 skill

```bash
# 在 fork 的仓库中
mkdir -p skills/requirement-clarifier

# 拷贝 4 个核心文件
cp "/Users/yingzhengzhang06-sys/Desktop/Skill技能包/github-mirrors/requirement-clarifier/SKILL.md" skills/requirement-clarifier/SKILL.md
cp "/Users/yingzhengzhang06-sys/Desktop/Skill技能包/github-mirrors/requirement-clarifier/README.md" skills/requirement-clarifier/README.md
cp "/Users/yingzhengzhang06-sys/Desktop/Skill技能包/github-mirrors/requirement-clarifier/README.en.md" skills/requirement-clarifier/README.en.md
cp "/Users/yingzhengzhang06-sys/Desktop/Skill技能包/github-mirrors/requirement-clarifier/LICENSE" skills/requirement-clarifier/LICENSE
```

### Step 3：更新索引 README

- `vercel-labs/agent-skills` 根目录的 `README.md` 有 skill 列表
- 按字母顺序加一行：

```markdown
- [requirement-clarifier](https://github.com/yingzhengzhang06-sys/requirement-clarifier) — Three-mode triage station for ambiguous requests
```

### Step 4：提交 PR

```bash
git add skills/requirement-clarifier/
git commit -m "Add requirement-clarifier: three-mode triage station"
git push origin main

# 用 gh 创建 PR
gh pr create --title "Add requirement-clarifier: three-mode triage station" --body "Adds the requirement-clarifier skill (router + growme + change + improve suite). Based on Luban 90/100 score + 3 independent-agent live replays."
```

---

## 3. PR 模板（直接复制粘贴）

### Title

```
Add requirement-clarifier: three-mode triage station
```

### Body

```markdown
## What this skill does

Three-mode triage station for ambiguous requests:
- **growme-mode** — turn vague intent into a requirement spec
- **change-mode** — turn a task pile into a routed execution plan
- **improve-mode** — audit an existing plan into an improvement checklist

## Why it should be in skills.sh

- Native Chinese scenarios (cross-runtime neutral)
- 3 independent-agent live replays + 1 cross-mode serial test
- 9-dimension Luban rubric score: 90/100
- 27 deliverable files (4 SKILL.md + 12 references + 3 examples + 4 assets + 4 metadata)
- MIT license
- 8 test-prompts.json live samples

## What makes it different from similar skills

| Dimension | Similar (mattpocock / obra / addyosmani) | This skill |
|---|---|---|
| Mode | Single clarification | **Three-mode unified** |
| Routing | Direct to plan | **Routes to 30+ specific skills** |
| Language | English-first | **Native Chinese scenarios** |
| Form | Single SKILL.md | **Suite: 3 sub-skills + router** |

## Checklist

- [x] SKILL.md with valid frontmatter
- [x] README.md (Chinese, house-style 10 sections)
- [x] README.en.md (English version)
- [x] LICENSE (MIT)
- [x] Cross-runtime: Claude Code / Codex / OpenCode / OpenClaw / Hermes
- [x] No private paths, no API keys, no fake data
```

---

## 4. 提交后必校验

| 校验项 | 命令 | 预期 |
|---|---|---|
| PR 通过 review | 1-7 天 | maintainer 审 |
| skill 出现在 https://skills.sh | 浏览器 | 列表可见 |
| 安装命令 | `npx skills add yingzhengzhang06-sys/requirement-clarifier` | 成功 |
| 描述/触发词/对比表 完整 | 浏览器打开 | 全部可见 |

---

## 5. 风险点

- **审核时间不确定**：skills.sh 由 Vercel Labs 维护,审核 SLA 不明
- **目录约定变化**：vercel-labs/agent-skills 的 `skills/` 目录约定可能变,需关注 main 分支
- **合并后修改**：合并后改 SKILL.md 需要再开 PR

---

## 6. 时间表

| 阶段 | 时间 | 动作 |
|---|---|---|
| 准备 | 2026-06-23 | 模板填写,推送 GitHub |
| Fork + PR | 2026-06-27+ | 提交 PR |
| 审核 | 1-7 天 | 等 Vercel Labs 审核 |
| 上线 | 审核通过 | 出现在 https://skills.sh |
