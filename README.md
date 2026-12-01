# lfs-wsl

将经过 SHA-256 校验的用户空间转换为可供 wsl --import 使用的 tar，并校验归档结构。

运行 `./run.sh lfs.tar.zst SHA256 lfs-wsl.tar`，将结果复制到 Windows。在 PowerShell 运行 `wsl --import LFS C:\WSL\LFS .\lfs-wsl.tar --version 2` 和 `wsl -d LFS -- /bin/bash -lc 'cat /etc/lfs-release'`。Linux CI 检查 tar 及 ELF 文件内容。WSL2 使用宿主管理的内核。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
