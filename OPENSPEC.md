<!-- OPENSPEC.md v2.1.1 -->

# OpenSpec — Windows Cleaner Tools

> 项目规格说明（OpenSpec）。描述本项目的范围、设计原则、能力边界与生命周期。

## 1. 项目定位

一套面向 Windows 的临时文件与缓存清理工具集，提供命令行批处理与图形界面两种形态，目标是在**便捷**与**安全**之间取得平衡：既能一键清理常见垃圾，又避免 v1.0.0 时期误删系统核心文件的风险。

## 2. 目标用户

- 需要定期清理 Windows 系统垃圾的普通用户。
- 希望以图形界面选择性清理、可中途停止的用户。
- 需要在多台机器上批量运行的运维/高级用户。

## 3. 非目标（Out of Scope）

- 注册表深度清理与优化（不在范围内，风险高）。
- 磁盘碎片整理、系统重装、驱动管理。
- 任何会删除用户个人文档、照片、媒体文件的操作。
- 远程/云端清理、企业集中管理（当前版本不支持）。

## 4. 形态与入口

| 文件 | 形态 | 说明 |
|------|------|------|
| `Windows_Cleaner_Enhanced.bat` | 命令行 | 增强版批处理，6 阶段清理 + 第三方缓存，管理员自检 |
| `Windows_Cleaner_GUI.ps1` | 图形界面 | PowerShell WinForms 零依赖 GUI，勾选 + 停止 |
| `启动清理工具.bat` | 启动器 | 隐藏控制台启动 GUI |
| `legacy/Windows_Cleaner.bat.disabled` | 归档 | v1.0.0，已禁用执行，仅参考 |

## 5. 设计原则

1. **安全优先**：v2.x 移除 v1.0.0 的所有危险项（`rescache`、`Setup`、整盘 `$Recycle.Bin`、IME/光标/帮助文件、禁用服务等）。
2. **最小权限提示**：未提权时明确提示，不静默失败。
3. **可重建优先**：默认只清理可由系统/软件自动重建的缓存与临时文件。
4. **零依赖**：GUI 仅依赖系统自带 PowerShell 5.1 与 .NET WinForms。
5. **透明可审计**：所有删除目标路径在代码与文档中公开列出。

## 6. 支持的 Windows 版本

- 命令行脚本：通过 `VER` 检测 XP / Vista / 7 / 8 / 8.1 / 10 / 11。
- GUI：依赖 PowerShell 5.1+ 与 .NET WinForms，覆盖 Windows 7 及以上。

## 7. 许可证

本项目以 **GNU General Public License v3.0（GPL v3）** 发布。你可以在该许可证条款下自由使用、修改和分发本软件。许可证全文见 [`LICENSE`](LICENSE)。

> 注意：这与早期 `legacy/` 脚本头部的 "provided as-is for personal use" 表述不同，当前项目以 GPL v3 为准。

## 8. 版本与发布

- 语义化版本（SemVer）：`主版本.次版本.修订号`。
- 文档与代码头注释同步升级版本号；变更记录见 [`CHANGELOG.md`](CHANGELOG.md)。
- 当前版本：**v2.2.1**（文档完善版本）。

## 9. 相关文档

- 使用说明（中文）：[`README.md`](README.md)
- 使用说明（英文）：[`README_EN.md`](README_EN.md)
- 变更记录：[`CHANGELOG.md`](CHANGELOG.md)
- 许可证：[`LICENSE`](LICENSE)
