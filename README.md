# GSD 中文版 (get-shit-done-cc 汉化版)

基于 [get-shit-done-cc](https://github.com/sgasser/get-shit-done-cc) v1.22.0 完整汉化版。

GSD 是一个专为 Claude Code 设计的项目管理工作流工具，帮助你用 AI 系统化地完成软件开发项目。

---

## 前提条件

- 已安装 [Claude Code](https://claude.ai/code)
- macOS 或 Linux 系统（Windows 请使用 WSL）

---

## 安装方法

打开终端，复制粘贴以下命令执行：

```bash
curl -fsSL https://raw.githubusercontent.com/lisitan/gsd-chinese/main/install.sh | bash
```

安装过程会自动：
1. 检测是否已安装旧版 GSD，如有则备份到 `~/.claude-gsd-backup-时间戳/` 目录
2. 下载中文版压缩包
3. 解压安装到 `~/.claude/` 目录

安装完成后重新打开 Claude Code 即可使用。

---

## 使用方法

在 Claude Code 对话框中输入以下命令：

### 第一次使用（新项目）

按顺序执行以下三步：

```
第一步：/gsd:new-project
```
初始化项目。会引导你回答几个问题，然后自动生成项目规划文档（PROJECT.md、ROADMAP.md 等）。

```
第二步：/gsd:plan-phase 1
```
为第 1 阶段创建详细执行计划。会生成 `.planning/phases/01-xxx/01-01-PLAN.md` 文件。

```
第三步：/gsd:execute-phase 1
```
执行第 1 阶段的所有计划。AI 会自动完成计划中的所有任务。

之后重复第二步和第三步，直到所有阶段完成。

---

### 常用命令一览

| 命令 | 说明 |
|------|------|
| `/gsd:new-project` | 初始化新项目，生成项目规划文档 |
| `/gsd:plan-phase 1` | 为第 1 阶段创建执行计划（数字换成对应阶段号）|
| `/gsd:execute-phase 1` | 执行第 1 阶段的所有计划（数字换成对应阶段号）|
| `/gsd:progress` | 查看当前项目进度，显示完成百分比和下一步操作 |
| `/gsd:discuss-phase 1` | 在规划前和 AI 讨论第 1 阶段的实现思路 |
| `/gsd:resume-work` | 恢复上次中断的工作，加载之前的上下文 |
| `/gsd:pause-work` | 暂停当前工作，保存工作状态以便下次继续 |
| `/gsd:add-phase 描述` | 在路线图末尾添加新阶段，例如：`/gsd:add-phase 添加用户登录功能` |
| `/gsd:quick` | 快速执行小任务，跳过完整的规划流程 |
| `/gsd:debug 问题描述` | 开始调试会话，例如：`/gsd:debug 登录按钮点击无响应` |
| `/gsd:settings` | 配置 AI 模型和工作流选项 |
| `/gsd:help` | 显示所有命令的完整说明 |

---

### 典型工作流示例

**开始一个新项目：**
```
/gsd:new-project
/clear
/gsd:plan-phase 1
/clear
/gsd:execute-phase 1
/clear
/gsd:plan-phase 2
/clear
/gsd:execute-phase 2
```

> 提示：每次执行命令前先输入 `/clear` 清空上下文，可以避免 AI 混淆之前的对话内容。

**中途暂停后继续工作：**
```
/gsd:progress
```
会显示当前进度并告诉你下一步该做什么。

**调试问题：**
```
/gsd:debug "表单提交后页面没有跳转"
```

---

## 生成的文件结构

安装并初始化项目后，会在你的项目目录生成以下文件：

```
.planning/
├── PROJECT.md        # 项目愿景和目标
├── ROADMAP.md        # 阶段路线图
├── REQUIREMENTS.md   # 需求列表
├── STATE.md          # 项目当前状态记录
├── config.json       # GSD 配置文件
└── phases/
    ├── 01-foundation/
    │   ├── 01-01-PLAN.md      # 第 1 阶段第 1 个计划
    │   └── 01-01-SUMMARY.md   # 执行完成后的总结
    └── 02-core-features/
        ├── 02-01-PLAN.md
        └── 02-01-SUMMARY.md
```

---

## 恢复英文原版

安装时会自动备份原版文件，备份目录为 `~/.claude-gsd-backup-时间戳/`。

也可以直接重新安装英文原版覆盖：

```bash
npx get-shit-done-cc@latest
```

---

## 版本信息

- 汉化版本：v1.22.0
- 原版项目：[get-shit-done-cc](https://github.com/sgasser/get-shit-done-cc)
