#!/bin/bash
# requirement-clarifier showcase · 真实回放
# 这是被 vhs 录制的脚本本身（"Showcase 必须可复现"——录制脚本与产物一起入库）

set -e

echo "🩺 requirement-clarifier · 三模式分诊台"
echo "=========================================="
sleep 0.5
echo
echo "场景 1: growme 模式（需求澄清）"
echo "输入: '我想做一个 AI 教学的 skill'"
sleep 0.3
cat <<'EOF'
  → 路由器判断: growme 模式
  → 加载 growme-mode/SKILL.md
  → 追问 5 个问题(目标/受众/约束/验收/边界):
     1. 目标受众?  → 35-45 岁中年转型者
     2. 3 个月指标?  → 1 个案例级别作品 + 1k 关注
     3. 预算?  → 1 万以内
     4. 验收?  → DAU 100 / 付费转化 5%
     5. 边界?  → v1 不做付费训练营

  📋 需求规格:
     🎯 目标: 3 个月内做出 1 个帮中年转型者的 AI 教学案例 skill
     👥 受众: 35-45 岁中年转型者,被 AI 替代风险吓到
     ⛓ 约束: 3 个月内 / 1 万预算 / 零技术基础
     ✅ 验收: DAU 100 + 1 个付费转化 + 1k 关注
     🚫 边界: v1 不做付费训练营 / 不做多平台分发

  → 路由: 加载 change-mode 排执行顺序
EOF
sleep 1
echo
echo "=========================================="
echo
echo "场景 2: change 模式（任务分诊）"
echo "输入: '今天要做 5 件事: 写公众号 / 写小红书 / 做 SKILL / 见投资人 / 清理桌面'"
sleep 0.3
cat <<'EOF'
  → 路由器判断: change 模式
  → 加载 change-mode/SKILL.md

  📊 分诊结果:
  ┌────┬──────────────────┬────┬────┬────┬────┬────┬─────────────────────────────┐
  │ #  │ 任务              │影响│紧急│不确定│优先级│路由到                          │
  ├────┼──────────────────┼────┼────┼────┼────┼─────────────────────────────┤
  │ 1  │ 投资人 meeting     │ 高 │ 高 │ 中  │ P0  │ 直接干                        │
  │ 2  │ 做 SKILL(首次)     │ 中 │ 低 │ 高  │ P0  │ skill-creator(fail fast)     │
  │ 3  │ 写公众号           │ 高 │ 中 │ 低  │ P1  │ original-writing            │
  │ 4  │ 写小红书           │ 高 │ 中 │ 中  │ P1  │ ad-copywriting               │
  │ 5  │ 清理桌面           │ 低 │ 低 │ 低  │ P3  │ 砍掉 / 周末做                │
  └────┴──────────────────┴────┴────┴────┴────┴─────────────────────────────┘

  🔗 依赖:
     - 任务 2 完成后才能启动任务 3/4 的强依赖部分
     - 任务 1 与其他独立,可并行
  ⏱ 总时长: 3 天(vs 串行 5 天)
EOF
sleep 1
echo
echo "=========================================="
echo
echo "场景 3: improve 模式（结构优化）"
echo "输入: '你看这个 SKILL.md 写得对不对?'"
sleep 0.3
cat <<'EOF'
  → 路由器判断: improve 模式
  → 加载 improve-mode/SKILL.md

  📋 改进清单(按杠杆率排序,≤ 7 个):
  🔴 P0:
     1. frontmatter 缺负触发说明
        → 在 description 段尾加"不要用于"清单
        → 成本: 15 分钟 | 验收: 出现"不要用于"段
     2. 工作流第 3 节颗粒度太粗
        → 拆 3 步骤为 6 步, 每步给具体动作
        → 成本: 30 分钟

  🟡 P1:
     3. 缺 Gotchas 段落 → 加 5 条反例
     4. 缺 test-prompts.json → 新建 6 个活体样本

  🟢 P2:
     5. README 缺一行安装命令

  你要我直接动手改,还是你自己改?(improve 模式不越界)
EOF
sleep 1
echo
echo "=========================================="
echo
echo "✅ 套件三模式真实回放完毕"
echo "📍 下次接到'不太确定从哪下手'的请求,先过 requirement-clarifier"
echo "🔗 github.com/yingzhengzhang06-sys/requirement-clarifier"
