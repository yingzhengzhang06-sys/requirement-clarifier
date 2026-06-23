# PUSH_COMMANDS · requirement-clarifier v3.0.0

> 编制日期：2026-06-23
> 状态：**待你手动执行**
> 目标仓库：`https://github.com/<your-github-username>/requirement-clarifier`
> 发布日期：2026-06-23（v3.0.0,私用第 10 天,作者显式授权跳过 14 天门槛）

---

## ⚠️ 第 0 步:先确认你的 GitHub 用户名（必须）

`yingzhengzhang06@gmail.com` 是邮箱,**不是** GitHub 用户名。

### 方法 1：登录 GitHub 后看右上角

- 登录 https://github.com
- 右上角头像旁边的文字 = 你的 GitHub 用户名
- 假设是 `yingzhengzhang06`（最常见）

### 方法 2：用 curl 反查邮箱

```bash
curl -s https://api.github.com/users/yingzhengzhang06 | jq -r '.login // "不存在"'
```

如果返回 `yingzhengzhang06` → 这就是你的用户名
如果返回 `"不存在"` → 试 `yingzheng-zhang06` / `yingzhengzhang-06` / 你注册时用的其他名字

### 方法 3：登录后看 URL

- 打开 https://github.com/settings/profile
- 浏览器地址栏 `github.com/<你的用户名>/...`

**确认后,把下面所有命令里的 `<your-github-username>` 替换成你的真实用户名**（一次性 sed 命令见第 6 步）。

---

## 第 1 步：在浏览器创建 GitHub 公开仓

⚠️ **这一步必须你手动做**（我没有你的 GitHub 登录态）

1. 打开 https://github.com/new
2. 填写：
   - **Repository name**：`requirement-clarifier`
   - **Description**：`Three-mode triage station for ambiguous requests (growme + change + improve)`
   - **Public** ✅
   - **Add a README file**: ❌ 不要勾（我们要自己 push）
   - **Add .gitignore**: ❌ 不要勾
   - **Choose a license**: ❌ 不要勾
3. 点 **Create repository**
4. 复制仓库 URL,形如 `https://github.com/<your-github-username>/requirement-clarifier.git`

---

## 第 2 步：替换占位符(一次性 sed)

⚠️ **在 git init 之前** 必须先把 7 个文件里的占位符替换成你的真实 GitHub 用户名

```bash
cd "/Users/<owner>/Desktop/Skill技能包/github-mirrors/requirement-clarifier"

# 把 <your-github-username> 替换成你的真实用户名(假设是 yingzhengzhang06)
USERNAME="yingzhengzhang06"  # ← 替换成你第 0 步确认的真实用户名

# 7 个文件统一替换
for f in README.md README.en.md CHANGELOG.md 00-发布就绪清单.md \
         .claude-plugin/marketplace.json LICENSE \
         assets/demo.sh assets/demo.tape \
         上架申请模板/01-ClawHub-上架申请.md \
         上架申请模板/02-skills.sh-上架申请.md \
         上架申请模板/03-AgentSkill.work-上架申请.md; do
  if [ -f "$f" ]; then
    sed -i '' "s/<your-github-username>/$USERNAME/g" "$f"
    sed -i '' "s/LearnPrompt/$USERNAME/g" "$f"
    echo "✅ $f"
  fi
done
```

**注意**:
- `sed -i ''` 是 macOS BSD sed 语法
- Linux 用户改为 `sed -i "s/.../.../g" $f`
- 替换后用 `grep -r "LearnPrompt\|<your-github-username>" .` 验证一遍(应该 0 命中)

---

## 第 3 步：清理 .DS_Store 等系统文件

```bash
cd "/Users/<owner>/Desktop/Skill技能包/github-mirrors/requirement-clarifier"

# 删 .DS_Store(macOS 系统文件,推上去丢人)
find . -name ".DS_Store" -delete

# 验证
find . -name ".DS_Store"
# 应该 0 命中
```

---

## 第 4 步:git init + 第一次 commit

```bash
cd "/Users/<owner>/Desktop/Skill技能包/github-mirrors/requirement-clarifier"

# 4.1 git init
git init
git branch -M main

# 4.2 第一次 commit
git add .
git commit -m "v3.0.0: first public release

Based on v2.1 polished version (Luban 9-dimension score: 90/100)
- 3-mode suite: router + growme + change + improve
- 27 deliverable files (4 SKILL.md + 12 references + 3 examples + 4 assets + 4 metadata)
- New in v3.0.0: README.en.md, CHANGELOG.md, 3 publisher application templates
- Cross-runtime: Claude Code / Codex / OpenCode / OpenClaw / Hermes
- License: MIT
- Released on private-use day 10 (author explicit waiver of 14-day threshold)

Known issues:
- Real showcase GIF missing (vhs 0.11 + ttyd 1.7.7 fault, see assets/diagnose-vhs.sh)
- Live user replay pending (v3.0.1)"
```

---

## 第 5 步:关联远程仓 + 推送

```bash
cd "/Users/<owner>/Desktop/Skill技能包/github-mirrors/requirement-clarifier"

# 5.1 关联远程仓(用你的真实用户名)
git remote add origin https://github.com/yingzhengzhang06/requirement-clarifier.git

# 5.2 验证远程仓
git remote -v
# 应该显示 origin https://github.com/yingzhengzhang06/requirement-clarifier.git

# 5.3 推 main 分支
git push -u origin main

# 5.4 创建 v3.0.0 tag
git tag -a v3.0.0 -m "v3.0.0: first public release"
git push origin v3.0.0
```

---

## 第 6 步:推送后必校验(5 项)

```bash
# 6.1 文件数(应该 36 个左右)
gh api repos/yingzhengzhang06/requirement-clarifier/contents/ | jq length

# 6.2 SKILL.md 存在
gh api repos/yingzhengzhang06/requirement-clarifier/contents/SKILL.md | jq -r '.name'

# 6.3 README.md 默认显示
gh api repos/yingzhengzhang06/requirement-clarifier/readme | jq -r '.name'

# 6.4 LICENSE 显示 MIT
gh api repos/yingzhengzhang06/requirement-clarifier/license | jq -r '.license.spdx_id'

# 6.5 v3.0.0 tag 存在
gh api repos/yingzhengzhang06/requirement-clarifier/tags | jq -r '.[].name'
```

**所有 5 项必须通过**。任一失败,看第 7 步 rollback。

---

## 第 7 步:rollback 方案(推送失败用)

### 方案 1:撤回最近 1 个 commit(保留 tag)

```bash
cd "/Users/<owner>/Desktop/Skill技能包/github-mirrors/requirement-clarifier"
git reset --soft HEAD~1  # 撤回 commit,文件保留
git status               # 验证文件还在
```

### 方案 2:删整个 GitHub 仓(最彻底)

1. 打开 https://github.com/yingzhengzhang06/requirement-clarifier/settings
2. 滚到底部 **Danger Zone** → **Delete this repository**
3. 输入仓库名确认删除

### 方案 3:撤回 tag

```bash
# 删本地 tag
git tag -d v3.0.0

# 删远程 tag
git push origin --delete v3.0.0
```

---

## 第 8 步:推送后立刻做的事

### 8.1 改 meta.json state 从 suspended → active

⚠️ **一次不可逆操作**,推送后立刻做

```bash
cd "/Users/<owner>/Desktop/Skill技能包/github-mirrors/requirement-clarifier"

# 改 meta.json
sed -i '' 's/"state": "suspended"/"state": "active"/' meta.json
sed -i '' 's/"review_status": "pending"/"review_status": "approved"/' meta.json
sed -i '' 's/"last_reviewed": null/"last_reviewed": "2026-06-23"/' meta.json

# 验证
cat meta.json
# 应该显示 state=active, review_status=approved, last_reviewed=2026-06-23

# 提交 + 推送
git add meta.json
git commit -m "chore: activate v3.0.0 (suspended → active)"
git push origin main
```

### 8.2 同时改本地仓库 A 镜像(可选,保持双根一致)

⚠️ 这是 luban 班规"主库原地保留"原则的**唯一例外**——只有 state 字段同步,SKILL.md 0 改动

```bash
SRC="/Users/<owner>/Desktop/Skill技能包/精修skills/01-AI增强/需求澄清与任务分诊（growme-change）"
sed -i '' 's/"state": "suspended"/"state": "active"/' "$SRC/meta.json"
sed -i '' 's/"review_status": "pending"/"review_status": "approved"/' "$SRC/meta.json"
sed -i '' 's/"last_reviewed": null/"last_reviewed": "2026-06-23"/' "$SRC/meta.json"
echo "✅ 本地仓库 A meta.json 已同步"
```

### 8.3 同步更新 `INDEX.md` 和打磨报告

在 `精修skills/13-元skill与治理/打磨报告/INDEX.md` 末尾追加一条:

```markdown
### 38. 需求澄清与任务分诊（growme-change / requirement-clarifier） — v3.0.0 ✅ 已公开发布 (2026-06-23)

- **精修日期**: 2026-06-23(v3.0.0 公开版,v2.1 + v2.2 基础上加 README.en.md + CHANGELOG.md + 3 份上架申请模板)
- **主库路径**: `精修skills/01-AI增强/需求澄清与任务分诊（growme-change）/`
- **公开仓库**: `https://github.com/yingzhengzhang06/requirement-clarifier`
- **打磨归档**: `精修skills/13-元skill与治理/打磨报告/requirement-clarifier-打磨报告.md`(v2.1,90 分)
- **九维评分**: v1 36 → v2.0 77 → v2.1 90(实测)→ v3.0.0 公开发布
- **发布就绪度**: 100%(27 个原始资产 + 6 份新文件 + 跳过 4 天门槛)
```

---

## 第 9 步:3 大索引注册(发布后 1-7 天内)

按 `上架申请模板/` 下的 3 份模板提交:
- `01-ClawHub-上架申请.md` → ClawHub
- `02-skills.sh-上架申请.md` → Vercel Labs agent-skills 仓库 PR
- `03-AgentSkill.work-上架申请.md` → AgentSkill.work

每份模板都已经把占位符填好(第 2 步 sed 替换),直接复制粘贴即可。

---

## 完整时间表

| 步骤 | 时间预估 | 风险 |
|---|---|---|
| 第 0 步:确认 GitHub 用户名 | 1 分钟 | 低(只是查) |
| 第 1 步:浏览器建仓 | 1 分钟 | 低 |
| 第 2 步:sed 替换占位符 | 30 秒 | 中(命令错可能误改) |
| 第 3 步:清理 .DS_Store | 10 秒 | 低 |
| 第 4 步:git init + commit | 30 秒 | 低 |
| 第 5 步:关联远程 + push | 1 分钟 | **中(不可逆)** |
| 第 6 步:5 项校验 | 1 分钟 | 低 |
| 第 7 步:rollback(可选) | 0 | 仅在失败时 |
| 第 8 步:meta.json active | 30 秒 | **中(一次不可逆)** |
| 第 8.2 步:同步本地仓库 A | 10 秒 | 低 |
| 第 8.3 步:更新 INDEX.md | 2 分钟 | 低 |
| 第 9 步:3 大索引注册 | 1-7 天 | 低 |

**总计:本地 10 分钟,索引注册 1-7 天。**

---

## 风险点总览

| 风险 | 等级 | 缓解 |
|---|---|---|
| GitHub 用户名填错 | 中 | 第 0 步先查,第 2 步 sed 验证 |
| 推送后想撤回 | 低 | 第 7 步 3 种 rollback |
| meta.json state 改错 | 低 | 第 8 步 git 追踪,可回滚 |
| 4 天私用门槛被质疑 | 低 | CHANGELOG.md v3.0.0 段诚实说明 |
| 别人提 issue 打扰 | 中 | 在 README 写"Issues only for bug reports" |
| LICENSE 版权名字 | 中 | 第 2 步 sed 替换 + 第 6 步校验 |

---

## 现在请你做的 3 件事(按顺序)

1. **第 0 步**:确认你的 GitHub 用户名(用 `curl` 查或登录看右上角)
2. **回复我**:「GitHub 用户名是 XXX」+ 「确认用这个邮箱做版权署名 / 或用真名」
3. **我帮你**:
   - 修正 LICENSE 里的版权声明(必须用真名,不能放占位符)
   - 把所有占位符批量替换成你的真实用户名(替你跑 sed)
   - 把 `meta.json` 的所有 `state` 字段从 suspended 改 active(推送后做)

**在你回我之前,我什么都不会做。** 这 3 件事你自己跑命令 + 给我确认。

你说一声"开始跑",我会给你完整的 1 次性命令块(从第 0 步到第 9 步)。
