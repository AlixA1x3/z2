# Z2.sh 解析报告

原始文件：`Z2.sh`（1,304,905 字节，37,526 行，`sh_v="4.5.24"`）
克隆产物：`z2.sh`（1,303,885 字节，37,367 行，`sh_v="4.5.24-neon.1"`）

## 1. 脚本总体结构（自上而下）

| 区段 | 行号（原版） | 说明 |
|---|---|---|
| 头部全局变量 | 1–26 | `sh_v` 版本号；8 个 ANSI 颜色变量 `gl_hui/gl_hong/gl_lv/gl_huang/gl_lan/gl_bai/gl_zi/gl_kjlan`；`canshu` 线路参数、`permission_granted`、`ENABLE_STATS`、Z2Panel 协议版本常量 |
| 内嵌适配器（GENERATED） | 27–1710 | 单引号 heredoc 内嵌的 Python 站点访问适配器（Nginx 配置无损解析/改写）、Z2Panel 应用锁、协议激活判断、linuxmirrors 镜像切换、全局参数 |
| 基础函数 | 1711–2065 | `run_command`、`canshu_v6`、`CheckFirstRun_true/false`、`send_stats`（埋点上报）、`yinsiyuanquan2`、`UserLicenseAgreement`、IP 获取、`install/remove` 包管理封装、systemd 封装、`break_end` |
| 主菜单与入口 | 2066 / 36970 | `Z2()` 调用 `Z2_sh()`；`Z2_sh` 是无限循环的交互式主菜单；文件末尾是一大段 `case "$1"` 命令分发（`k update / k app / k web / k ssl / k f2b ...`） |
| Docker / 网络 / 防火墙 | 2074–3095 | `install_docker`、镜像/容器管理、IPv6、iptables、端口开放、DDOS 规则、国家 IP 规则、防火墙面板 |
| LDNMP 建站栈 | 3096–6875 | Nginx/MySQL/PHP 安装与事务化更新、证书自动续期/替换、站点管理、WAF（内嵌 Python 的 `shared_waf_*`）、防 CC、gzip/br/zstd、缓存、优化 |
| 应用市场 / Docker 应用 | 6876–7940 | `docker_app`、`docker_app_plus`、容器端口屏蔽、Z2Panel 非交互安装协议、应用锁 |
| fail2ban / 系统调优 | 7941–9090 | fail2ban 管理（内嵌配置管理）、系统调优项、SSH 防护、重启 |
| LDNMP 状态与反代 | 9091–9953 | 安装状态、WordPress、反向代理、负载均衡（L4 stream）、站点表格与到期时间 |
| 服务与系统面板 | 9954–14519 | Z2Panel Web 面板、BBR、网络/DNS/SSH/WSL、回收站、备份中心、日志/环境变量菜单 |
| 系统信息 / 更新 / 清理 | 14520–15314 | `linux_info`（系统信息面板）、`linux_update`、`linux_clean` |
| 工具集 | 14630–36969 | `linux_tools`、`linux_bbr`、`linux_docker`、`linux_test`、`linux_Oracle`、`linux_ldnmp`、`linux_panel`（应用市场）、`linux_work`、`fail2ban_panel`、`stream_panel`、`sshkey_panel`、`linux_Settings`（101 项系统设置）、`linux_file`、`linux_cluster`、`games_server_tools`、`Z2_Affiliates`、`Z2_update`、`k_info` |
| Z2Panel 协议适配器 | 34300–34958 | 账户管理（`Z2Panel_account_*`，读写 passwd/shadow/sshd_config，带锁与快照回滚）、网络操作、系统调优、病毒扫描的 JSON 协议实现 |

函数总数：**744** 个 shell 函数（`^name()` 形式）。脚本通过 `bash -n` 语法校验。

## 2. UI 渲染架构

- 全脚本颜色全部来自 8 个全局 ANSI 变量（原版共 828 处引用），因此**只要替换头部颜色变量，全脚本所有面板立即换肤**。
- 原版配色：灰 37、红 31、绿 32、黄 33、蓝 34、紫 35、亮青 96。
- 主菜单 `Z2_sh()`：`clear` → 打印 ASCII 艺术字与 17 项编号菜单（1–16 常用功能、17 Z2Panel Web 面板、00 更新、0 退出）→ `read -e -p` → `case` 分发 → `break_end` 暂停。
- `break_end()`：统一的操作完成/失败提示 + 按任意键继续。
- 子菜单函数（`linux_tools`、`linux_Settings` 等）都复用同一套 `gl_*` 颜色与 `echo -e` 输出，所以换肤天然覆盖全部子面板。

## 3. 克隆版改动清单

| 项目 | 原版 | 克隆版 |
|---|---|---|
| 文件/命令 | `Z2.sh` / `k` | `z2.sh` / `z2`（安装到 `/usr/local/bin/nt`、`/usr/bin/nt`） |
| 版本号 | `4.5.24` | `4.5.24-neon.1` |
| 品牌 | Z2脚本工具箱 / Z2Panel | 霓虹东京 NEON TOKYO 工具箱 / NeonPanel（仅可见文案，内部函数名与协议常量保持兼容） |
| 配色 | 16 色 ANSI | 24-bit 真彩色 Neon Tokyo 调色板（见下） |
| 主菜单 | 单列 ASCII 文字 | 霓虹渐变 ASCII banner + 三列霓虹菜单 + 洋红分隔线 + 琥珀高亮 |
| `break_end` | 绿色"操作完成" | 霓虹绿/红/洋红带符号提示 |
| 埋点 | `send_stats` POST 到 `api.Z2.pro/api/log` | `ENABLE_STATS="false"`，`send_stats()` 改为空函数；内嵌 Python 的 `stats_enabled = False` |
| 更新源 | 作者仓库 `Z2/sh` | 顶部 `NT_REPO="YOUR_GITHUB_USER/z2"`（部署到自己的仓库后改这一行即可） |
| 镜像代理 | `gh.Z2.pro` | `gh-proxy.com` |
| 广告/关于 | 原作者的推广链接 | 替换为个人 GitHub 占位链接与改版说明 |
| 命令帮助 | `k ...` 示例 | `nt ...` 示例（`k_info` 重写） |

## 4. Neon Tokyo 调色板

```
gl_kjlan / nt_cyan    #00F0FF  霓虹青（主色）
gl_zi    / nt_magenta #FF2AD1  霓虹洋红
nt_purple             #9B59FF  霓虹紫
nt_pink               #FF5FA2  霓虹粉
gl_huang / nt_amber   #FFC46B  霓虹琥珀（高亮/推荐）
gl_lv    / nt_green   #50FA7B  霓虹绿（成功）
gl_hong  / nt_red     #FF3C5C  霓虹红（错误）
gl_lan                #4696FF  霓虹蓝
gl_hui   / nt_dim     #7A70A0  雾紫灰
gl_bai                \e[0m    复位
```

## 5. 独立化（自托管镜像）

- 原脚本所有 `raw.githubusercontent.com/Z2/*`、第三方 raw 脚本、`github.com/Z2/*/raw/*` 资源已下载到 `mirror/`（102 个文件，约 70 MB，含 Z2Panel 节点二进制）。
- 脚本内所有下载路径改为 `${gh_proxy}${NT_MIRROR}/...`，`NT_MIRROR=raw.githubusercontent.com/${NT_REPO}/${NT_BRANCH}/mirror`；`set-repo.sh` 负责替换占位符 `YOUR_GITHUB_USER/z2`。
- 内嵌 Python（WAF 运行时 / Nginx 配置更新）改为相对路径，前缀由调用处传入 `${gh_proxy}${NT_MIRROR}/`。
- 应用市场改为下载 `mirror/Z2/apps.tar.gz` 解压到 `~/apps`，不再 `git clone Z2/apps.git`；`Z2Panel.conf` 已从压缩包移除（54 个配置），主菜单 17 号入口与 `nt app Z2Panel` 提示已删除。
- Z2Panel 轻量节点更新器指向 `mirror/Z2/Z2Panel/releases/latest`，使用镜像内的 `SHA256SUMS` 校验节点二进制。
- 移除 `docker.Z2.pro` 镜像源；`gh_proxy` 由 `NT_GH_PROXY` 控制。
- 仍为外部依赖：第三方官方 Releases 二进制、系统软件源。

## 6. 验证

- `bash -n z2.sh` 通过；所有内嵌 Python heredoc `compile()` 通过。
- 镜像引用校验：63 个字面路径 + 动态路径（版本/配置/节点二进制）全部存在于 `mirror/`。
- `refresh_apps_catalog` 本地 HTTP 服务器实测成功解压出 59 个应用配置。
- 主菜单已在隔离环境中渲染并截图（`preview.png` / `preview.html`）。
- 全脚本 `api.Z2.pro` 引用 0 处，原作者域名/仓库路径 0 处。
