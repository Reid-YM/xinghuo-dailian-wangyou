# 星维 Windows 管家 v1.0.0
星维网络服务工作室 · Windows 10/11 x64 · .NET 8 WPF · 离线优先。

功能：电脑总览、硬件信息、进程管理、启动项只读查看、软件清单、驱动导出、磁盘健康状态、临时文件清理、网络诊断、Defender 状态、SHA-256 文件查重、SFC/DISM/CHKDSK、网络配置备份、系统还原点入口、系统工具箱。

安全原则：不关闭 Defender、防火墙或 UAC；启动项默认只读；重复文件只报告不自动删除；临时清理仅针对系统临时目录。部分操作需要管理员权限。温度与 SMART 数据取决于设备和驱动支持。

GitHub Actions 会在云端 Windows 环境构建自包含 EXE 和安装包。进入仓库 Actions，打开最新 Windows Build 工作流，在 Artifacts 下载 Starwei-Windows-Manager-Windows-x64。当前无代码签名证书；首次下载可能触发 SmartScreen。构建成功不等于所有 Windows 版本均已实机验收。