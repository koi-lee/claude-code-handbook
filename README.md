# Claude Code Handbook · Claude Code 实践手册

[简体中文](README.md) · [English](README.en.md) · [繁體中文](README.zh-TW.md)

## 最新教程 · 2026-12-30 整理

[**新手小白如何在 Mac 上科学使用 Claude Code**](docs/MAC-CLAUDE-CODE.md)：Mac 直接使用与 UTM 两条路线、安装授权、首次请求与复验。[网络实测与分流边界](docs/NETWORK-VERIFICATION.md)。 [下载 PDF](docs/MAC-CLAUDE-CODE.pdf)。

12 月 3 日已在 Mac 完成 CLI 授权和首次回复；12 月 21 日已在 UTM 复验客户端重启后的最小请求。12 月 27 日的 Mac、OPPO、iPhone 分流结果分别记录，UTM 分流更新暂缓。真实项目文件任务与长期稳定性仍未验收。下方保留 11 月的 Desktop 历史文章，不代表最新 CLI 状态。

[**从零开始：完整安装路线**](docs/START-HERE.md) · [在线阅读](https://docs.siheai.uk/zh-cn/) · [安装命令](docs/INSTALL.md) · [只读环境检查](scripts/check-environment.sh)

从 Mac 上的独立 Linux 工作台开始，记录 Claude 工具的安装、配置与使用证据。面向希望分清工具入口、复现步骤并排查问题的读者。

**当前实测范围**：本仓库首篇记录覆盖 Claude Desktop 在 UTM Debian ARM64 中的安装、邮箱登录与聊天。Claude Code CLI 已安装，但真实项目任务尚未验证；仓库名不代表这些能力已全部验收。

**订阅实测**：[iPhone 开通 Claude Pro、完成 Persona 身份验证，并在 UTM 确认 Pro 权益](docs/IOS-PRO-VERIFICATION.md)。

## 首篇实测：Mac UTM 中安装 Claude Desktop

**Apple Silicon Mac · UTM · Debian ARM64 · 官方 Claude Desktop Linux 测试版**

作者：[Koi的AI转型手记 / Koi Lee](https://github.com/koi-lee)
实测记录日期：2026-11-04；全新虚拟机复跑：2026-11-05

我的日常工作和开发都在 Mac 上。在大陆使用 Claude 时，我曾遇到“所在国家或地区不受支持”的提示。这让我开始单独管理 Claude 的使用环境，避免与 Mac 已有的网络代理、浏览器状态和开发配置混在一起。

我在 UTM 中建立了独立 Linux 工作台，先用网页版，再安装官方 Claude Desktop；当前环境已完成邮箱登录和实际聊天。本教程记录环境准备、网络检查、安装与登录，并提供 Claude Code 的首个代码任务练习。

**环境隔离用于减少配置混用，不能改变服务的地区和账号要求，也不保证长期可用。Claude Code CLI 已安装，登录与真实项目任务仍待验证。**

## 开始前：你需要准备什么

**第一次安装请先读[从零开始](docs/START-HERE.md)**：包括 UTM、Debian 桌面、来宾网络、Desktop 和可选 CLI 练习。下文保留已完成的 Desktop 实测，新增路线与未验证部分分别标注。

1. 在 Linux 中检查架构：应为 `arm64`，不是 Mac 的终端。
2. 在同一虚拟机的浏览器里确认能访问官方 Claude 页面。页面可达与账号可用分开检查；网络不通先处理网络。
3. 按 [安装命令](docs/INSTALL.md) 安装，以普通 Linux 用户启动。
4. 本人设置密钥环、完成邮件验证，点击 **Open Link** 返回应用。
5. 发消息收到回复后，再检查退出重开是否保留登录。

想用 Claude Code 编程？前往[从零开始第 7 节](docs/START-HERE.md)，完成本人登录和文件任务；这部分尚未实测，不把桌面端安装当作 CLI 完成。

给 Agent 执行时，先读 [执行检查表](docs/AGENT-RUNBOOK.md)；步骤有停止条件，登录与密码由本人处理。

## 这份开源记录能帮你什么

- 区分 Claude 网页、桌面端、Claude Code 命令行和 Cowork，避免装错工具。
- 在已有 UTM Linux 桌面上安装正确架构的官方客户端。
- 理解密钥环密码、邮箱验证和“Open Link”回跳。
- 用一张验收清单区分安装成功、能聊天和能做项目。
- 用只读脚本检查本地环境，不收集账号、Cookie 或节点密钥。


## 先看实际完成到了哪里

| 项目 | 结果与依据 |
| --- | --- |
| Linux 桌面 | Debian 13 ARM64，2 vCPU、约4GB内存、32GB磁盘 |
| 官方桌面客户端 | 4.16336.0 / arm64，软件包安装状态正常 |
| 密钥环 | 用户本人设置密码后，客户端进入登录页 |
| 邮箱登录 | 邮件验证后从 Firefox 回跳桌面客户端 |
| 实际聊天 | 用户提供的客户端截图显示已收到回复、历史会话已同步 |
| 账号套餐 | 截图为 Free；没有完成付费升级 |
| Claude Code CLI | 2.1.308 已安装；本轮未完成 CLI 登录及真实项目任务 |
| Cowork | 来宾没有 /dev/kvm，不满足所需虚拟化条件 |
| 重开后保留登录 | 新验证机退出重开及正常关机再开机后，均保留登录 |
| 全新虚拟机复跑 | Debian 13.7.0 ARM64、Xfce、2GB 内存、20GiB 虚拟盘；Desktop 安装、登录和真实聊天通过 |
| 重启后网络 | 代理服务自动运行，IPv4 HTTPS 请求仍经原 Evoxt 马来西亚出口；未完成完整 IPv6 泄漏验收 |
| 多天、多网络下稳定性 | 待验证 |

版本仅记录这次测试，不表示读者安装时仍是最新版。本文没有声称验证了 Claude Code 编程、Cowork 或长期账号安全。

## 1. 先分清四种入口

**网页版**适合聊天、上传材料；**Claude Desktop**是独立桌面应用；**Claude Code CLI**在终端中处理项目；**Cowork**是桌面端的另一种任务工作方式，有额外环境要求。桌面端也能提供 Code 入口，但安装客户端不会自动开通付费能力。

套餐与平台能力会变化，安装前核对[官方安装和功能表](https://support.claude.com/en/articles/10065433-install-claude-desktop)。我们当前免费账号验证的是聊天。

## 2. 准备独立 Linux 桌面

已有可用 UTM 虚拟机，可以直接往下走。新建环境时：

1. 从 [UTM 官网](https://mac.getutm.app/)安装应用，使用 Debian 官方 ARM64 安装介质。
2. 在 Apple Silicon 上选择 ARM64 Linux 虚拟化；本次使用 UTM QEMU 后端，未使用 x86 模拟或 Rosetta。
3. 参考本次配置分配2核、4GB内存、32GB磁盘，安装带桌面的 Debian。它是测试配置，不是大型项目的性能推荐。
4. 正常启动 Linux，在终端执行下方命令；Debian 中 dpkg 的架构名称应为 arm64，uname 通常显示 aarch64。

```bash
cat /etc/os-release
uname -m
dpkg --print-architecture
df -h /
```

[UTM Linux 文档](https://docs.getutm.app/guest-support/linux/)提供来宾工具说明。虚拟机仍占用 Mac 的内存和磁盘，最小化窗口不等于关机。文件共享默认保持最少，只给测试项目开放需要的目录。

## 3. 先检查网络，再判断账号

这次虚拟机配置了独立网络服务。普通 HTTPS 与显式代理检查曾返回相同出口；浏览器检测也有对应截图。这些结果只覆盖当时测试的路径。

```mermaid
flowchart LR
    A[Mac: daily workspace] --> B[UTM: Linux guest]
    B --> C[Guest network configuration]
    C --> D[Official Claude services]
    B --> E[Guest project files]
```

虚拟机有自己的配置，但基础连接仍依赖 Mac 和上游网络。不要因为开启 TUN，就断言所有协议、IPv6、DNS 和故障恢复都按预期运行。

可以用 [Net.Coffee](https://ip.net.coffee/claude/)辅助观察，但它不是 Anthropic 官方安全认证。机房 IP、检测分数或“未检测到代理”不能推出账号安全。DNS 解析器的 IP 与网页出口不同，也不自动表示泄漏；需要结合解析路径判断。浏览器检查不等于 CLI 检查。

### 切换网络或重启后的复查

在一次 macOS 与 UTM Linux 的测试中，宿主仅启用 TUN，系统代理关闭。重启代理客户端并重新启动来宾后，在来宾内核对实际节点、浏览器与终端出口，再用不读项目文件的最小请求验证 Claude Code，得到了预期回复。本次未测试整台 Mac 重启或所有 IPv6 故障情形。

复测时先确认实际选中的线路，再检查浏览器的 IPv4、IPv6、DNS 和 WebRTC，以及启动 CLI 的终端是否有额外代理变量。选择确实经代理转发的检测目标。如果出现非预期出口、自动回退或无法核实路径，先停止调用。客户端重启、来宾重启、整机重启和更换网络需分别记录。

本仓库不提供地区伪装、验证码绕过或封禁规避操作。应在符合服务条件的情况下使用。另需注意：核对当天，[地区政策页面](https://www.anthropic.com/legal/supported-regions)标注生效日为2026-11-12，晚于本次实测日期；[10月8日公告](https://www.anthropic.com/news/2026-usage-policy-update)说明了更新安排，不能把未来版本误标为当天已经生效。

### 本次使用的 VPS

虚拟机使用 **Evoxt 吉隆坡 VPS，VM-0.5，每月 500GB 流量**；Mac 日常环境使用的 RackNerd 是另一台服务器，不要混淆。本次能登录和聊天，但速度不理想，500GB 对我的日常需求也偏少，不据此推荐所有读者购买。新机器的 IP 和线路表现需要另测。

[Evoxt 推广链接](https://console.evoxt.com/aff.php?aff=5503)

## 4. 安装官方 ARM64 客户端

完整命令放在 [INSTALL.md](docs/INSTALL.md)，三种语言共用一个命令来源，避免翻译后命令不一致。

流程是：核对系统 → 下载并核验官方签名 → 添加官方 apt 源 → 模拟安装查看依赖 → 安装客户端和密钥环 → 普通用户启动。

本次第一次模拟安装提示依赖不可用，更新 Debian 软件包索引后恢复。不要为解决依赖问题混装其他发行版的软件源，也不要关闭签名验证。

由于当前来宾没有 KVM，我们未安装 Cowork 推荐的嵌套虚拟化组件。该选择不构成完整 Cowork 环境。

## 5. 第一次启动：密码到底是哪一个

运行应用后可能出现 **Choose password for new keyring**。

这是给 Linux 密钥环新设置密码，用于保护保存的登录凭据。它不是 Claude 账号密码；是否与 Linux 登录密码相同，由本人选择。不要设空密码来跳过加密。

把实际设置的密码保存在密码管理器中，标题可写 `UTM · Claude Linux · Default Keyring`，用户名填写 Linux 用户名。不要误存管理器自动生成的另一个密码。

## 6. 邮箱验证后，回到桌面端

1. 在客户端填已有账号邮箱，选择 Continue with email。
2. 在虚拟机浏览器里登录自己的邮箱，打开本次登录邮件。
3. 点击邮件链接后，Firefox 可能询问是否允许 claude.ai 用 Claude 打开链接。
4. 确认目标是刚安装的官方应用，点击 **Open Link**。不必勾选永久允许。
5. 回到桌面应用，检查账号名称、套餐和历史会话，再发一条不含隐私的测试消息。

登录链接可能过期。失效时回到客户端重新请求一次，不连续反复点击旧邮件。身份验证由账号本人完成，不导入其他浏览器的 Cookie。

![真实截图：Firefox 请求打开 Claude，点击右下角 Open Link。](assets/01-open-link.png)

真实截图：Firefox 请求打开 Claude，点击右下角 Open Link。

![真实截图：回到 Desktop 首页。首页证明已登录；仍需发消息验证聊天。](assets/02-desktop-home.png)

真实截图：回到 Desktop 首页。首页证明已登录；仍需发消息验证聊天。

## 7. 我遇到的两个问题

**设置密钥环后出现白屏。** 本次正常结束并重新打开客户端后，出现欢迎页并能进入登录页。这是一次恢复结果，尚未确定白屏根因，不建议一开始删配置、重装或关闭应用沙箱。

**UTM 输入偶尔丢字。** 本次自动化输入完整邮箱时发生缺字，降低输入速度后正确。提交前逐字核对邮箱，比连续重试登录更重要。

Linux 桌面顶部任务栏可切换 Firefox 与 Claude；Alt + Tab 切换来宾应用。Mac 的 Command + Tab 切换的是宿主应用，二者别混用。

## 8. 安装完成后，用这张清单验收

- [ ] 桌面客户端可以启动，显示正确账号。
- [ ] 发出简单消息并收到实际回复。
- [ ] 正常退出、重开，确认登录是否保留。
- [ ] 正常关机再启动虚拟机，复查网络与客户端。
- [ ] 如果要用 Code，先确认套餐，再在空白测试目录完成一次真实文件修改和运行。
- [ ] 检查哪些文件只在来宾中，哪些共享给 Mac。
- [ ] 明确本次没验证的项目，不把待验证写成通过。

可在 Linux 内运行本仓库的 [只读环境诊断脚本](scripts/check-environment.sh)：

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

脚本只检查系统、架构、软件包、KVM、可用内存与磁盘。不联网、不读取密钥环或账号，不输出真实公网 IP，不会替你登录或修改设置。运行通过也不表示账号具备使用资格。

## 参考视频：借鉴的是方法，不是安全保证

参考：技术爬爬虾 TechShrimp 的[《如何长期稳定使用Claude订阅，原理+实操的手把手教学》](https://www.youtube.com/watch?v=8lNWd7PvvCU)。作者以 Windows Hyper-V 演示，我的增量是 Mac UTM、ARM64 官方桌面安装、密钥环及登录回跳的实际记录。

| 视频中的方向 | 本文的处理 |
| --- | --- |
| 用独立环境减少混杂 | 保留为环境管理方法，不解释为防封机制 |
| 分别观察出口、DNS、UDP | 保留排查思路，说明测试覆盖范围 |
| Windows 网卡操作 | 不照搬到 Linux，避免误断虚拟机上游连接 |
| 检测全绿、时区/语言对齐 | 不作为官方资格或安全保证，不要求伪造所在地 |
| 养号、额度留余量、备用账号 | 没有因果证据，不作为教程步骤 |

本文不是视频字幕翻译，也没有重新分发视频、作者截图或第三方软件包。视频作者的观点与本次实测结论分别标注。

## 留下可复用的证据

复现时欢迎提供系统版本、架构、失败步骤和**脱敏后的错误信息**。请勿提交邮箱、验证码、Cookie、节点链接、密钥或整机镜像。

如果这份记录节省了你的排查时间，欢迎 Star；想看我继续记录 AI 编程和产品实践，欢迎[关注 Koi Lee](https://github.com/koi-lee)。

文档使用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)，原创脚本使用 [MIT](LICENSE)。转载需保留作者、来源链接并标注修改；第三方作品不纳入本仓库授权。详见 [NOTICE](NOTICE.md)。


![新验证机登录后的首页。该图只证明登录；真实聊天与重启后的结果见上方验收表。](assets/05-desktop-signed-in.png)
