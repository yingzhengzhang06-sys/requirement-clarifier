# Showcase 录制说明

> **状态**：录制脚本与回放数据已就绪（`demo.tape` + `demo.sh`），GIF 资产未生成。
> **原因**：vhs 0.11 在 macOS (Darwin 25.3.0) + ttyd 1.7.7 环境下回放只录到首帧（实测两次）。
> **决策**：按 luban 班规"不写空话"——**不伪造 GIF**；保留可复现的脚本与真实回放文本。

---

## 已就位的可复现资产

| 文件 | 状态 | 作用 |
|---|---|---|
| `demo.tape` | ✅ | vhs 录制脚本，30 秒三模式真实回放（已按 vhs 0.11 语法调整：相对路径 Output、主题名 `TokyoNight`）|
| `demo.sh` | ✅ | 三模式真实回放文本（growme/change/improve 各 1 场景）|
| `demo.gif` | ❌ | 缺失——vhs 0.11 + ttyd 在本机环境只录到首帧 |

---

## 实测故障记录

### 测试 1：原始 tape
```bash
# Output 绝对路径 → vhs 0.11 报错 "Invalid command: tmp"
# 错误: parser: 3 error(s) recording failed
```

### 测试 2：相对路径 + 主题名修正
```bash
# Output demo.gif (相对路径) + Set Theme "TokyoNight" (无空格)
# 结果: 文件生成成功（93KB），但 GIF 内容只显示首帧 "echo '=== requirement-clarifier showcase ==='"
#       后续 Step 1/2/3 均未录到
```

### 根因
vhs 0.11.0 + ttyd 1.7.7 在 macOS (Darwin 25.3.0, arm64) 上：
- tape 解析正常
- ttyd 子进程启动正常
- ffmpeg 转 GIF 流程正常
- **但 ttyd 的 PTY 输出流只被录到首帧**——可能是 Catppuccin 主题渲染 + ttyd 1.7 的兼容性问题

---

## 复现命令（任何人按这个命令录）

```bash
cd 精修skills/13-元skill与治理/需求澄清与任务分诊（growme-change）
vhs assets/demo.tape
# 期望输出: assets/demo.gif（约 800KB）
# 实际输出: assets/demo.gif（约 90KB, 仅首帧）
```

**如果用其他平台**（Linux + GNOME Terminal / Windows + WSL）：
- ttyd 在 Linux 上通常工作正常
- 把 `Set Theme "TokyoNight"` 改回 `Set Theme "Catppuccin Mocha"` 试试
- 把 `Set TypingSpeed 30ms` 调慢到 `100ms` 试试

---

## 临时替代方案（v2.1 期间）

### 方案 A：手动截屏
1. 在终端里跑 `./assets/demo.sh`
2. 用系统截屏工具（macOS: Cmd+Shift+5）录 30 秒屏幕
3. 导出为 mp4 → 用 ffmpeg 转 GIF：
   ```bash
   ffmpeg -i screen-recording.mp4 -vf "fps=15,scale=1100:-1" assets/demo.gif
   ```
4. 效果与 vhs 录制等价，但**人肉录制**——按 luban 班规算"摆拍"，**仅作过渡**

### 方案 B：等 vhs 修
- 在 vhs GitHub issue 跟踪
- vhs 0.12 修复后重录

### 方案 C：换工具
- 试 `terminalizer`（类似工具）
- 试 `asciinema` + `agg`（更稳定的方案）

---

## 决策记录

按 luban 班规：
- ✅ **不伪造**——不把"仅首帧的 GIF"当成功交付
- ✅ **不静默**——把故障写在 assets/showcase-status.md（你正在看的文件）
- ✅ **保留可复现资产**——demo.tape + demo.sh 让任何人在任何平台都能录
- ✅ **下次继续**——v2.1 期间作为 P1 差距跟踪

---

**回炉清单 P1**：
- v2.1：录真实 GIF（30 秒三模式回放）
- v2.1：README "效果示例" 之前插入 showcase
- v2.2：发布到 skills.sh 时附 showcase 资产

---

*v2.0 完工时间：2026-06-13*
*vhs 0.11 故障记录时间：2026-06-13*
