# GSD 中文版 (get-shit-done-cc 汉化版)

基于 [get-shit-done-cc](https://github.com/sgasser/get-shit-done-cc) v1.22.0 完整汉化版，适合中文用户使用 Claude Code 进行项目开发。

## 安装

```bash
curl -fsSL https://raw.githubusercontent.com/lisitan/gsd-chinese/main/install.sh | bash
```

## 使用

安装完成后，在 Claude Code 中使用以下命令：

| 命令 | 说明 |
|------|------|
| `/gsd:new-project` | 初始化新项目 |
| `/gsd:plan-phase 1` | 规划第一阶段 |
| `/gsd:execute-phase 1` | 执行阶段 |
| `/gsd:progress` | 查看项目进度 |
| `/gsd:help` | 查看所有命令 |

## 核心工作流

```
/gsd:new-project → /gsd:plan-phase → /gsd:execute-phase → 重复
```

## 恢复英文版

安装时会自动备份原版文件到 `~/.claude-gsd-backup-*` 目录，可随时恢复。

也可以重新安装原版：

```bash
npx get-shit-done-cc@latest
```

## 版本

- 汉化版本：v1.22.0
- 原版项目：[get-shit-done-cc](https://github.com/sgasser/get-shit-done-cc)
