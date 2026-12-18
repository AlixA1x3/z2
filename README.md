# Z2 · NEON TOKYO 工具箱

![Z2 主菜单预览](preview.png)

> 单文件 Linux 运维工具箱 `z2.sh` + 本地自托管镜像 `mirror/`，界面采用 Neon Tokyo 霓虹夜色风格，命令统一为 `z2`。

---

## 简介

Z2 是一个基于 Bash 的 Linux 服务器运维与建站工具箱，将系统信息、系统更新、清理、Docker、防火墙、LDNMP 建站、应用市场、证书、SSH、备份、集群等常用功能集中在一个交互式菜单中，同时支持命令行子命令调用。

本仓库为**完全独立版本**：

- 全脚本 24-bit 真彩色 Neon Tokyo 配色，统一 UI 组件与双列菜单布局
- 命令名统一为 `z2`，安装路径 `/usr/local/bin/z2` 与 `/usr/bin/z2`
- 所有模板、脚本、配置、应用列表均镜像在仓库 `mirror/` 目录，支持本地离线优先读取
- 移除了原脚本的统计上报逻辑，无遥测、无外链作者信息
- WAF 安全包已重新清理并用自己的 RSA-3072 密钥重签，脚本内置公钥与哈希校验
- 应用市场 54 个应用配置打包在 `mirror/z2/apps.tar.gz`

---

## 目录结构

| 路径 | 说明 |
|---|---|
| `z2.sh` | 主脚本，约 1.28 MB，包含全部菜单、函数与内嵌 Python 适配器 |
| `mirror/` | 自托管资源镜像（约 141 MB）：脚本、配置模板、应用包、节点二进制等 |
| `set-repo.sh` | 将脚本内的仓库地址重新绑定到指定 GitHub 仓库：`./set-repo.sh 用户名/仓库名 [分支]` |
| `ANALYSIS.md` | 脚本结构解析与改动说明 |
| `preview.html` / `preview.png` | 主菜单渲染预览 |

### mirror/ 目录说明

```text
mirror/
├── z2/
│   ├── sh/                  # 运维脚本（network-optimize、证书续期、备份、管理脚本等）
│   ├── nginx/               # Nginx 站点配置模板、更新版本、WAF 安全包与已签名频道清单
│   ├── docker/              # LNMP / Docker 应用 compose 模板
│   ├── config/              # fail2ban、prometheus 等配置
│   ├── Website_source_code/ # 建站源码包（WordPress、模板、maccms 等）
│   ├── python-for-vps/      # 集群安装脚本
│   ├── apps.tar.gz          # 应用市场 54 个应用配置
│   └── Z2Panel/releases/latest/  # Z2Panel 节点/代理二进制与 SHA256SUMS
└── <第三方 org>/<repo>/...  # 脚本运行所需的第三方原始脚本镜像
```

---

## 环境要求

- Linux（Debian / Ubuntu / CentOS / Rocky / Alpine / OpenWrt 等，脚本内置多包管理器适配）
- Bash 4+，常见基础命令：`curl`、`wget`、`tar`、`grep`、`awk`、`sed`
- 系统级功能需要 root 权限（`sudo -i` 或以 root 运行）
- WAF / 证书 / Docker 等功能需要 Docker、Python 3.11+、OpenSSL 等对应组件
- 终端支持 ANSI 24-bit 真彩色（推荐 `xterm-256color` 及常见现代终端）

---

## 快速开始

### 方式一：本地运行

```bash
git clone https://github.com/AlixA1x3/z2.git
cd z2
chmod +x z2.sh
sudo ./z2.sh
```

### 方式二：远程拉取运行

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/AlixA1x3/z2/main/z2.sh)
```

### 安装命令

首次运行脚本会自动把自身复制到 `~/z2.sh` 并安装命令入口：

```text
/usr/local/bin/z2  ->  ~/z2.sh
/usr/bin/z2        ->  /usr/local/bin/z2
```

之后在任意终端直接输入 `z2` 即可启动主菜单。

### 重新绑定仓库

```bash
./set-repo.sh 你的用户名/你的仓库名 main
```

该脚本会修改 `z2.sh` 里的 `Z2_REPO`、README/协议链接、内嵌节点更新地址等所有仓库引用。

---

## 配置项

脚本顶部定义以下变量，支持环境变量覆盖：

| 变量 | 默认值 | 说明 |
|---|---|---|
| `Z2_REPO` | `AlixA1x3/z2` | GitHub 仓库路径，用于更新与镜像地址 |
| `Z2_BRANCH` | `main` | 分支名 |
| `Z2_SCRIPT_NAME` | `z2.sh` | 脚本文件名 |
| `Z2_MIRROR` | `raw.githubusercontent.com/${Z2_REPO}/${Z2_BRANCH}/mirror` | 资源镜像根地址 |
| `Z2_GH_PROXY` | `https://gh-proxy.com/` | GitHub 加速代理，置空则直连 |
| `Z2_LOCAL_MIRROR` | 自动探测 | 本地镜像根目录，存在时应用列表优先本地读取 |

`Z2_LOCAL_MIRROR` 自动探测顺序：脚本所在目录的 `mirror/` → `$HOME/REA/2/mirror` → `/home/alix/~/REA/2/mirror` → `/home/alix/REA/2/mirror`。

---

## 界面设计

### Neon Tokyo 调色板

| 用途 | 色值 |
|---|---|
| 主色 / 标题青 | `#22E6FF` |
| 霓虹洋红 / 强调 | `#FF42D0` |
| 霓虹紫 | `#9B7BFF` |
| 霓虹粉 | `#FF7EB6` |
| 琥珀 / 高亮推荐 | `#FFC46B` |
| 霓虹绿 / 成功 | `#5EF59B` |
| 霓虹红 / 错误 | `#FF4D6D` |
| 雾紫灰 / 次要文字 | `#6E6891` |

### UI 组件

- `z2_ui_title`：带 76 列渐变横条与副标题的页面头部
- `z2_ui_section`：`◆ 分组名` 分区标题
- `z2_ui_hr`：统一宽度分隔线
- `z2_ui_row`：双列菜单条目，使用 `ESC[43G` 绝对列定位，不依赖中文字符宽度，任何终端字体都对齐
- `z2_ui_item`：单列菜单条目
- `z2_ui_kv`：系统信息键值行，使用 `ESC[23G` 对齐值列
- `z2_ui_input`：统一 `❯ 请输入你的选择:` 霓虹输入提示，带 EOF 退出保护
- `break_end`：统一结果提示（成功/取消/失败）与暂停

---

## 主菜单功能

| 编号 | 功能 | 说明 |
|---|---|---|
| 1 | 系统信息查询 | 主机、硬件、资源、网络、时间等分区键值卡片 |
| 2 | 系统更新 | 调用系统包管理器更新 |
| 3 | 系统清理 | 清理缓存、日志与垃圾 |
| 4 | 基础工具 | 常用工具安装状态检测、批量安装/卸载、屏保与小游戏 |
| 5 | BBR 管理 | BBR/BBRv3 拥塞控制管理 |
| 6 | Docker 管理 | Docker 安装、容器、镜像、网络、卷、备份迁移 |
| 7 | WARP 管理 | Cloudflare WARP 管理脚本 |
| 8 | 测试脚本合集 | IP 质量、流媒体解锁、测速、路由追踪等 |
| 9 | 甲骨文云脚本合集 | Oracle Cloud 相关工具 |
| 10 | LDNMP 建站 | Nginx/MySQL/PHP/Redis 环境、WordPress、论坛、CMS、反向代理、负载均衡 |
| 11 | 应用市场 | 54 个 Docker 应用配置，本地镜像优先 |
| 12 | 后台工作区 | 后台任务与批量执行 |
| 13 | 系统工具 | 102 项系统设置与工具（见下） |
| 14 | 服务器集群控制 | 多服务器管理与批量执行 |
| 15 | 广告专栏 | 推广信息页 |
| 16 | 游戏开服脚本合集 | 游戏服务器部署脚本 |
| 00 | 脚本更新 | 检查更新、立即更新、自动更新开关 |
| 0 | 退出脚本 | 退出主菜单 |

### 系统工具（13）分组

- **安全与账户**：快捷键、登录密码、密码登录模式、Python 版本、端口、SSH 端口、DNS、重装系统、禁用 root 建号、IPv4/IPv6 偏好
- **网络与服务**：端口占用、虚拟内存、用户管理、密码生成、时区、BBR3、防火墙、主机名、更新源、定时任务、hosts、SSH 防御、限流关机、密钥登录、TG 监控、OpenSSH 修复、内核升级/优化
- **存储与工具**：病毒扫描、文件管理、语言、命令行美化、回收站、系统备份、SSH 工具、分区管理、历史记录、rsync、命令收藏夹、网卡工具、日志工具、系统变量
- **高级**：留言板、一条龙调优、重启服务器、隐私与安全、z2 命令参考、卸载 Z2 脚本

---

## 常用命令

```bash
z2                         # 主菜单
z2 info                    # 系统信息
z2 update                  # 系统更新
z2 clean                   # 系统清理
z2 swap 2048               # 设置虚拟内存
z2 time Asia/Shanghai      # 设置时区
z2 bbr3                    # BBRv3 面板
z2 docker                  # Docker 管理
z2 docker ps               # 容器列表
z2 app                     # 应用市场
z2 app 26                  # 按编号操作应用
z2 web                     # LDNMP 站点管理
z2 web cache               # 清理站点缓存
z2 wp                      # 安装 WordPress
z2 fd                      # 反向代理
z2 stream                  # 四层负载均衡
z2 ssl                     # 证书申请
z2 ssl ps                  # 证书到期查询
z2 fhq                     # 防火墙面板
z2 dkdk 8080               # 开放端口
z2 gbdk 7800               # 关闭端口
z2 fxip 127.0.0.0/8        # 放行 IP
z2 zzip 177.5.25.36        # 阻止 IP
z2 sshkey                  # SSH 公钥管理
z2 fail2ban                # fail2ban 管理
z2 frps / z2 frpc          # 内网穿透服务端/客户端
z2 backup                  # 系统备份与恢复
```

---

## 应用市场

- 应用配置来自 `mirror/z2/apps.tar.gz`，解压到 `~/apps`
- `refresh_apps_catalog` 先检查本地镜像 `Z2_LOCAL_MIRROR/z2/apps.tar.gz`，不存在时才从 `raw.githubusercontent.com/${Z2_REPO}/${Z2_BRANCH}/mirror/z2/apps.tar.gz` 下载
- 支持 `~/apps-local/*.conf` 存放本地自建应用，但与内置应用同名时以官方配置为准
- 应用条目显示已安装状态（`/home/docker/appno.txt` 数据、标题绿色高亮）

---

## 自托管镜像与离线能力

- 脚本所有资源 URL 形如 `${gh_proxy}${Z2_MIRROR}/z2/...`，镜像已上传到本仓库 `mirror/`
- 本地运行时若存在 `Z2_LOCAL_MIRROR`，应用市场直接读取本地文件，不依赖网络
- 仓库包含约 141 MB 镜像文件；其中 `mirror/z2/Website_source_code/refs/heads/main/wp-latest.zip` 为 68.59 MB，GitHub 会提示超过 50 MB 建议大小，但可正常上传与拉取
- 节点/代理二进制在 `mirror/z2/Z2Panel/releases/latest/`，附带 `SHA256SUMS` 校验

---

## WAF 安全包

- WAF 包位于 `mirror/z2/nginx/<revision>/waf/`，包含 `ban.py`、`configure.py`、`policy.py`、`nginx_edit.py`、`example-policy.json`、`cloudflare-ips.json`、`legacy-jails.local`
- `mirror/z2/nginx/main/waf/channels/stable-v1.json` 为已签名频道清单（RSA-3072 / SHA-256），脚本内嵌对应公钥进行验签
- 脚本内嵌 `BASELINE` 与 `shared_waf_manifest` 哈希已与仓库文件一致
- 相关字符串已统一为 `z2` / `z2panel` 命名，系统服务与日志标记保持脚本内一致

---

## 更新与自动更新

- 菜单 `00 脚本更新` 从 `https://raw.githubusercontent.com/${Z2_REPO}/${Z2_BRANCH}/z2-log.txt` 读取更新日志，对比远端 `z2.sh` 的 `sh_v` 版本号
- 立即更新会先备份 `~/z2.sh.bak`，下载校验文件头后覆盖，并同步更新 `/usr/local/bin/z2`
- 开启自动更新会在 crontab 写入每天凌晨 2 点执行的定时任务（避开已有 `z2.sh` 条目）

---

## 故障排查

### 应用列表 404

旧版本从远程仓库拉取 `mirror/z2/apps.tar.gz`；当仓库为空或路径变更时会 404。现已改为本地镜像优先，若本地不存在再访问：

`https://raw.githubusercontent.com/AlixA1x3/z2/main/mirror/z2/apps.tar.gz`

### 菜单颜色或对齐异常

请使用支持 ANSI 24-bit 真彩色的终端，并确认 `TERM` 设置为 `xterm-256color` 或类似值。

### 权限不足

系统级操作请使用 root：`sudo ./z2.sh`。

---

## 说明

- 本项目为个人定制独立版本，仅供学习与个人服务器运维使用。
- 脚本内部分功能依赖第三方官方 Releases 二进制（如 yt-dlp、immich、typecho、linkstack 等），这些文件仍从各自官方发布页下载。
- `mirror/` 中少数编译好的节点/代理二进制内部字符串无法修改，其余脚本、配置、模板均已清理并统一为 Z2 命名。
- 当前版本：`sh_v="4.5.24-neon.1"`
