# Mac 上用 Claude 总遇到连接问题？从零搭建独立使用环境

[English](START-HERE.en.md) · [繁體中文](START-HERE.zh-TW.md) · [实测记录](../README.md)

在大陆使用 Claude，遇到地区限制提示或连接问题，又不想反复改动 Mac 的日常配置？

这份教程带你从零准备独立的 Linux 工作台，分开管理网络、应用和登录状态。完成后，你应能检查每个入口的连接、安装并登录 Desktop，并在具备 Claude Code 使用资格时完成第一个文件任务。

我此前收到过“所在国家或地区不受支持”的提示。连接超时、地区限制与账号暂停要分别排查；虚拟机不改变服务资格，也不能保证不封号。

**证据范围（2026-11-05）**：已在第二台全新 UTM 虚拟机中，从 Debian ARM64 ISO 完成 Xfce 安装、独立网络配置、Desktop 安装、本人邮箱登录及真实聊天；退出重开、正常关机再开机后，网络与登录均恢复。新机实际使用 2GB 内存、20GiB 虚拟盘；下文建议的 4GB/32GB 为更宽裕的配置。GUI 代理客户端路线未复跑；本次使用独立 Mihomo 服务。CLI 登录和真实项目任务仍未验证。

## 0. 先选目标，再准备材料

| 你想做什么 | 走哪条路 |
| --- | --- |
| 聊天、写作、分析文件 | 网页即可；想要独立窗口再装 Desktop |
| 让 Claude 读写项目、运行代码 | 继续到第 7 节 CLI；Desktop 聊天成功不能代替它 |
| 保留 Mac 现有环境，分开管理配置 | 按本文建立 UTM 来宾；并非所有人都需要虚拟机 |
| Intel Mac、Windows、服务器无桌面 | 不照抄 ARM64 路线，先选对应平台的官方安装方案 |

Mac 左上角苹果菜单 → 关于本机：芯片应为 Apple M 系列。建议为本例预留 4GB 内存和 32GB 虚拟盘，并额外留出 ISO、安装下载及增长空间；资源不足时先停止，不要删已有文件腾空间。

准备：UTM、Debian **arm64 netinst ISO**、本人邮箱与符合官方要求的 Claude 账号、可用且获准的网络连接。Desktop Free 聊天与 CLI 的订阅或 API 计费是两回事，先核对官方访问资格，不要为了测试自动开通付费。

账号不能注册、地区不受支持或被暂停时，在官方支持渠道处理。虚拟机和 VPS 都不会改变账号资格。

### 先看懂这几个词

- **Mac / 宿主机**：你现在日常使用的电脑。
- **Linux / 来宾**：UTM 窗口里的另一套系统；它的终端和文件夹不是 Mac 的。
- **Desktop / 桌面端**：可独立打开窗口聊天的 Claude 应用。
- **CLI / 命令行**：在终端运行 `claude`，让它处理当前项目。
- **网络服务配置**：本人服务商提供的配置，不是 Claude 账号，也不是买一台 VPS 就自动拥有。

**怎么读**：首次安装按 1 → 6 节完成桌面聊天；只想编程可在第 5 节网络检查后直接到第 7 节，Desktop 不是 CLI 的前置依赖。已有 Linux 桌面从第 4 节开始；没有可用网络服务先解决第 5 节前提，不反复尝试登录。

代码块只复制内容，不复制 `bash` 标签；每块运行后先看结果，不一次粘贴整篇。密码由本人在本机填写。


### 开始前先确认能走通

- **已有可用连接和本人配置**：按第 1–6 节继续。
- **只有一台 VPS，尚未部署网络服务**：先停在第 5 节。这篇不覆盖服务端搭建，购买 VPS 不等于已经完成网络准备。
- **目标是 Claude Code 编程**：先核对使用资格；本篇实测终点是 Desktop 聊天，CLI 练习仍待验证。


## 1. 在 Mac 下载两样东西

1. 从 [UTM 官网](https://mac.getutm.app/)下载并安装，打开 UTM。网页下载与商店版本的价格以各自入口为准，不必为本文购买商店版。
2. 从 [Debian netinst 页面](https://www.debian.org/distrib/netinst)选择 arm64 镜像。文件名应包含 `arm64` 和 `netinst.iso`；不要选 amd64、云镜像 qcow2 或 Windows 包。
3. 按下载目录的校验文件验证镜像；Mac 终端可运行 `shasum -a 512`，后面空格并拖入 ISO 文件。将整行摘要与官方 SHA512SUMS 对比。校验值不一致先重新下载，不继续安装。

UTM 官方的 [Debian 页面](https://docs.getutm.app/guides/debian/)含旧版与 Rosetta 内容，仅参考界面概念；本路线用 ARM64，不开启 Rosetta。

## 2. 在 UTM 创建虚拟机

操作位置是 **Mac 的 UTM 窗口**：

1. 点“+”或“创建新虚拟机”，选 **Virtualize / 虚拟化 → Linux**，不是 Emulate / 模拟。
2. 选择刚下载的 ISO。为接近现有实测环境，使用 QEMU 路线；若界面出现“Use Apple Virtualization”，本路线不勾选。
3. 分配 4096MB 内存、2 个 CPU 核心、32GB 存储。先不设共享文件夹，避免把 Mac 的整个主目录交给来宾。
4. 命名为 `Claude Workspace`，保存。网络先保留默认 NAT/共享类设置，不选桥接、不添加公网转发端口。
5. 启动后应出现 Debian 安装菜单。若进入 UEFI Shell 或黑屏，先关机检查 ARM64 架构、ISO 是否挂载及启动顺序，不反复创建机器。

## 3. 安装 Debian 图形桌面

操作位置是 **UTM 里的 Debian 安装器**。不同版本用词可能略有变化，按 [Debian 安装手册](https://www.debian.org/releases/stable/arm64/ch06s03.en.html)核对。

1. 进入安装器，选择你能读懂的语言、实际所在地和键盘布局。不要为检测评分伪造语言或所在地。
2. 主机名可填 `claude-workspace`；家用环境的域名通常可留空。
3. root 密码可按 Debian 的普通用户 sudo 路线留空；随后创建你自己的普通用户和密码。密码只在本机输入并保存，不贴聊天。若选择设置 root 密码，后续先由管理员配置 sudo，不要直接用 root 运行 Claude。
4. **分区是确认点**：只在这台新虚拟机的空白虚拟盘中选择引导式使用整个磁盘。核对容量约 32GB；若出现已有资料或不认识的磁盘，停止。本文不授权擦除真实磁盘或已有虚拟机。
5. 选择可达的 Debian 软件镜像。没有 HTTP 代理就留空；只有组织或本人已配置代理时才填对应地址，不能照抄别人的地址。
6. 软件选择保留“Debian desktop environment”“Xfce”和“standard system utilities”。不需要远程维护时不选 SSH server。
7. 完成引导程序安装后重启。如果又回到安装菜单，正常关机，在 UTM 弹出 ISO，再启动；不要再次分区。

成功标志：输入普通用户密码后看到 Xfce 桌面，而不是只有命令行。

![UTM：选择 Debian ARM64 ISO](../assets/03-utm-arm64-iso.png)

![Debian：新虚拟磁盘的自动分区结果](../assets/04-debian-partitions.png)

图中为本次 20GiB 空白虚拟盘，安装器显示约 21.5GB；你的容量应与自己创建的磁盘一致。确认写入仅针对这台新机，不要照图选择其他磁盘。

### 安装器里容易选错的地方

- 启动菜单选 **Graphical install / 图形化安装**。
- root 密码的两个输入框都留空；下一步“完整姓名”可填昵称，再设置小写英文用户名，记住它用于系统登录。随后两次输入的是这个普通用户的新密码。
- 本次分区顺序：**引导式使用整个磁盘 → 核对新虚拟盘容量 → 所有文件放在同一分区 → 结束分区并写入 → 是**。最后一步才会写入所选磁盘，确认前再次核对目标。不要选 LVM、加密 LVM 或手动分区来照搬本例。
- “扫描其他安装介质”选 **否**；软件选择用空格切换勾选，保留 Xfce、Debian 桌面与标准工具，取消其他桌面。


## 4. 在 Linux 检查系统，准备基本工具

在来宾的 Applications / 应用程序菜单打开 Terminal / 终端。Linux 终端常用 `Ctrl+Shift+V` 粘贴；Mac 的 `Command+V` 不一定传入来宾。

```bash
cat /etc/os-release
uname -m
dpkg --print-architecture
whoami
```

预期：Debian；`aarch64`；`arm64`；你刚创建的用户名而不是 root。若不符，先回查系统与架构。

```bash
sudo apt-get update
sudo apt-get install curl ca-certificates gnupg git python3 firefox-esr spice-vdagent
```

`sudo` 提示输入的是 **Linux 用户密码**，输入时不显示字符是正常现象。报错时先读最后几行，不继续后面的命令块；不要关闭签名检查。剪贴板或分辨率集成可参考 [UTM Linux 来宾支持](https://docs.getutm.app/guest-support/linux/)，并正常注销重登后检查。

## 5. 网络：配置在虚拟机里，逐个入口验证

**UTM 的 NAT 只提供基础连接，不等于独立出口。** `127.0.0.1` 在 Linux 中指 Linux 自己，不是 Mac。直接把 Mac 的本地代理地址抄进来通常不通。

先在 Firefox 打开 Debian 官网和官方 Claude 页面：

- 两者都不通：检查 UTM 网络设备、来宾连接和基础 DNS。
- Debian 可达、Claude 不通：检查获准网络的路由与官方可用范围，不反复注册账号。
- 浏览器可达、终端不通：浏览器代理与 CLI 的设置可能不同，不能用浏览器结果代替 CLI。

### 按你手里的材料选择路径

| 现在有什么 | 下一步 | 完成标志 |
| --- | --- | --- |
| 来宾已经能联网 | 分别检查 Firefox 和终端，不重新装代理 | 两个入口都走你预期的连接 |
| 本人的 Clash/Mihomo YAML 或订阅链接 | 在来宾客户端导入，再选节点；操作见下文 | 配置加载无错误、节点可连接 |
| 只有 VPS 登录信息 | 先读[自建 VPS 网络指南](https://koi-lee.github.io/vps-selfhost-guide/)，完成服务端部署并取得自己的客户端配置，再回到这里 | 已有服务端、连接参数与可导入配置 |
| 什么都没有 | 先确认自己的使用资格与网络准备方案；暂不登录 Claude | 已有获准连接，不以购买完成代替部署完成 |

该链接是通用自建网络指南，不是本次 Evoxt 的逐项复现，也不保证 Claude 账号可用。先审阅所需域名、证书、维护与费用，不为跟教程自动购买。

### 导入配置前先核对

1. 确认配置属于你，适用于 Clash/Mihomo；单个 `vless://` 或 `ss://` 链接不等于完整 YAML，先向服务提供者取得兼容配置，不直接当订阅导入。
2. 在来宾浏览器下载或保存文件。若文件只在 Mac，先复制到专用临时文件夹再按 UTM 的共享方式传入；不要共享整个主目录，也不要通过聊天或公开仓库传配置。
3. 客户端 Profiles／订阅中：本地 YAML 选本地文件导入；订阅 URL 选远程配置并在本机粘贴。确认配置能加载，再启用该配置。各版本按钮名称可能不同。
4. 到 Proxies／代理选预期节点，再按下文检查应用路径。节点延迟测试通过只证明节点探测，不代表 Claude 登录通过。
5. 导入失败先读格式错误或订阅请求错误；出现证书错误不要关闭证书校验，保留旧配置并查来源。不要把含令牌的 URL 或完整 YAML 发给 Agent。

### 已有可用网络

直接继续。不要为了教程购买 VPS，也不需要把所有读者的配置改成作者的配置。

### 需要在来宾单独管理代理

前提是已有合法获准的代理服务和私有配置。**VPS 是服务器，不是开机即用的代理**；没有已部署的服务与配置时，不能跳过这一步。本文不提供买完 VPS 后的一键服务器部署脚本，也不发布作者凭据。

图形化可选路径：在 Linux 浏览器从 [Clash Verge Rev 项目 Releases](https://github.com/clash-verge-rev/clash-verge-rev/releases)选择 Linux ARM64 的 `.deb`，核对项目发布信息，不从同名下载站取包。用文件管理器复制该文件的完整路径，在终端输入 `sudo apt install `，拖入文件后执行。不要安装 x64 或 Mac 的 dmg，也不要用通配符同时安装 Downloads 中全部 deb。

安装后从应用菜单启动 → 在 Profiles / 订阅中导入本人配置 → 在 Proxies / 代理中选择预期节点。订阅链接与 YAML 可能含密码，不上传第三方转换网站或 Issue。

系统代理只覆盖遵循它的应用；需要 TUN 时，按 [项目术语与服务说明](https://www.clashverge.dev/guide/term.html)在**来宾内**安装服务并开启 TUN，再逐项检查。TUN 会修改来宾网络路由，先保存原配置；异常时关闭刚开启的 TUN 并回查日志，不改 Mac 的代理、不盲目关 IPv6 或防火墙。本项目原实测用的是独立 Mihomo 服务，此 GUI 路线未在该 Debian 机器重装验证。

### CLI 需要显式 HTTP 代理时

只有当 **Linux 本地客户端已提供 HTTP 监听端口** 才用此方法。它适用于 CLI，不替 Desktop 配置网络。[官方网络文档](https://code.claude.com/docs/en/network-config)说明 CLI 支持 HTTP/HTTPS 代理，不支持直接填写 SOCKS 代理。

在同一个 Linux 终端设置实际地址，例如本地端口为 7890 时：

```bash
export HTTPS_PROXY=http://127.0.0.1:7890
export HTTP_PROXY=http://127.0.0.1:7890
export NO_PROXY=localhost,127.0.0.1
curl -I --connect-timeout 15 https://claude.ai
```

`7890` 只是示例，以来宾客户端显示的端口为准。出现超时先查服务、端口、DNS和路由；403 不能当作账号被封的结论。不要用 `curl -k` 绕过证书校验。临时配置只影响该终端及其子进程；测试后可用 `unset HTTPS_PROXY HTTP_PROXY NO_PROXY` 清除这三项临时变量。

Firefox 与终端分别检查网络出口，预期是否一致由你选定的配置决定；第三方评分不作为账号安全认证。不要上传自己的真实 IP、完整网络配置和日志截图。

## 6. 安装并登录 Claude Desktop

在 Linux 内取得本仓库：

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

若已下载 ZIP，进入解压后的仓库目录即可，不必再克隆。脚本只是本地信息检查。

1. 打开 [官方 ARM64 安装命令](INSTALL.md)，逐节执行：架构 → 签名 → 软件源 → 安装 → 普通用户启动。
2. 若出现密钥环提示，设置并保存 **Linux 密钥环密码**；不是让你输入 Claude 密码。
3. 在客户端填写本人账号邮箱，在同一来宾浏览器打开当次登录邮件，选择 Open Link 返回应用。

![Firefox 请求打开 Claude，点击 Open Link](../assets/01-open-link.png)

4. 回到桌面首页，核对账号与套餐。首页只证明登录，不证明已完成聊天。

![实际登录后的 Desktop 首页](../assets/02-desktop-home.png)

5. 发“请用中文回复一句你好”，确认实际回复；正常退出重开，再检查是否保留登录。本次新验证机已通过；读者仍需在自己的机器上复验。

Free 聊天不能据此推断 Claude Code 可用；不需要编程的读者到此即可。

![新验证机已登录 Desktop；聊天与重启验收结果见实测范围。](../assets/05-desktop-signed-in.png)

### 密码分别用在哪里

| 提示位置 | 应输入什么 |
| --- | --- |
| Debian 登录页、sudo | 安装 Debian 时创建的普通用户密码，不是 Mac 密码 |
| 新建 Linux 密钥环 | 自己设置并保存的密钥环密码；可与 Linux 用户密码一致，保持加密 |
| 解锁已有密钥环 | 当时设置的密钥环密码，不要另造一个 |
| Claude 邮箱验证 | 到本人邮箱完成当次验证；不要把验证码或登录链接交给 Agent |

### 收尾验收：不要只看首页

1. 问一个普通问题，确认收到有内容的回复，例如“请解释 Git 和 GitHub 的区别”。不提交密码、配置或不必要的环境信息。
2. 正常退出 Claude，再启动，检查登录是否保留。
3. 用 Linux 的关机菜单正常关机，等 UTM 显示已停止。推出安装或配置 ISO，再启动并登录 Linux。
4. 不手动重启代理，分别检查浏览器和终端，再打开 Claude。网络可达、账号仍登录分别记录；失败先查网络服务和密钥环。


## 7. Claude Code：安装后完成第一个小任务

此节按 [官方 Quickstart](https://code.claude.com/docs/en/quickstart)整理，**本项目只验证过 CLI 安装，尚未验证以下登录和项目任务**。先确认当前订阅或 Console 访问资格及可能费用，不自动购买、开余额或开启额外用量。

在 Linux 普通用户终端下载官方安装器到本地后查看：

```bash
curl -fsSL https://claude.ai/install.sh -o /tmp/claude-code-install.sh
less /tmp/claude-code-install.sh
```

按 `q` 退出阅读。确认来自官方来源且愿意执行后：

```bash
bash /tmp/claude-code-install.sh
```

按安装器输出处理 PATH，重新打开终端后执行 `claude --version`。若仍提示找不到命令，用 `~/.local/bin/claude --version` 检查；不要把安装失败当成单纯 PATH 问题。核对 [官方安装说明](https://code.claude.com/docs/en/setup)。不要以 sudo 安装到普通用户账户，也不需要先手动装 Node 来运行原生安装版。

创建一个不含私密文件的练习目录：

```bash
mkdir -p ~/Projects/claude-first-task
cd ~/Projects/claude-first-task
ls -la
```

如果目录已有不认识的文件，先停止，另选空目录。根据 CLI 提示由本人在官方页面完成登录，阅读目录信任与权限提示后再决定。权限不放开到整个 Mac，也不启用跳过权限检查。

确认目录为空后，运行以下命令启动 CLI，再按屏幕提示完成本人登录：

```bash
claude
```

在 Claude 中输入：

```text
只在当前目录创建 hello.py。用 Python 标准库打印 Hello, Claude。
不要安装依赖，不联网，不读取其他目录。先说明计划，等我同意再写文件。
```

看过计划后批准写入，退出会话或在另一终端进入同一目录检查：

```bash
cat hello.py
python3 hello.py
```

预期输出 `Hello, Claude`。文件存在、内容符合要求且实际运行成功，才算第一个代码任务完成；版本号和登录成功都不能替代它。遇到账户权限、额度或费用提示时停止，由本人决定。

## 8. 文件、密码与日常使用

- Mac、Linux 登录、Linux 密钥环和 Claude 账号不是同一个密码；分别命名保存。
- 练习项目先放 `~/Projects`，这里是 Linux 内部目录，不等于 Mac 桌面。先用不含秘密的文件测试共享文件夹，再开放单个项目；不要共享密码库、SSH 密钥或整个用户目录。
- 关闭时用 Linux 正常关机，等 UTM 停止；最小化仍会占内存。本机历史上出现过来宾 reboot 卡住，日常先正常关机再开机，强制断电不是常规步骤。

## 9. 最终验收与求助

按顺序记录：桌面启动 → 架构正确 → 浏览器网络 → 终端网络 → Desktop 安装 → 本人登录 → 实际聊天 → 退出重开 → 可选 CLI 文件任务。

失败时只提供系统与架构、卡在哪一步、脱敏错误。不要提交密码、验证码、邮件登录链接、API Key、订阅链接或整机镜像。给 Agent 执行时使用 [分阶段检查表](AGENT-RUNBOOK.md)。

### 常见卡点

| 现象 | 先检查 |
| --- | --- |
| ISO 找不到、无法启动 | 文件类型是否为 ARM64 ISO、是否挂载；不要将云镜像当 ISO |
| 重启又回安装器 | 弹出安装 ISO，不重新分区 |
| 只进入命令行 | 是否安装桌面并选中 Xfce，回看安装日志，不从头擦盘 |
| sudo 不可用 | 用户权限配置；不用 root 直接运行 Claude |
| 软件源下载失败 | 基础网络与镜像，保留签名检查 |
| CLI 超时、浏览器正常 | 同一来宾的终端代理/TUN路径，不复制 Mac 的回环地址 |
| Open Link 没打开应用 | 是否已安装、是否选中正确应用、邮件是否过期 |
| 能聊天但 Code 不可用 | 资格、套餐和 CLI 登录状态，不重复安装桌面端 |

当前提供 ISO 选择、磁盘分区、邮箱回跳与登录首页的真实截图；密钥环及部分安装步骤仍缺配图，按文字和成功标志核对，不把缺图当成已验证画面。本文不承诺长期账号安全。
