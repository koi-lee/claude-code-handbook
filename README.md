# Claude Code Handbook · Claude Code 实践手册

[简体中文](README.md) · [English](README.en.md) · [繁體中文](README.zh-TW.md)

[在线阅读](https://docs.siheai.uk/zh-cn/) · [安装命令](docs/INSTALL.md) · [只读环境检查](scripts/check-environment.sh)

从 Mac 上的独立 Linux 工作台开始，记录 Claude 工具的安装、配置与使用证据。面向希望分清工具入口、复现步骤并排查问题的读者。

**当前实测范围**：本仓库首篇记录覆盖 Claude Desktop 在 UTM Debian ARM64 中的安装、邮箱登录与聊天。Claude Code CLI 已安装，但真实项目任务尚未验证；仓库名不代表这些能力已全部验收。

## 首篇实测：Mac UTM 中安装 Claude Desktop

**Apple Silicon Mac · UTM · Debian ARM64 · 官方 Claude Desktop Linux 测试版**

作者：[Koi的AI转型手记 / Koi Lee](https://github.com/koi-lee)
实测记录日期：2026-11-04

我想在 Mac 上保留日常开发环境，再给 Claude 准备一个独立工作台。最初只在虚拟机里用网页版，后来发现，我更需要一个有独立窗口、能继续探索本地开发工作流的客户端。

这次我在 UTM 的 Debian ARM64 虚拟机中，安装了官方 Claude Desktop，通过邮箱完成登录，并收到了实际聊天回复。这篇整理安装过程、密钥环和登录回跳等问题，也说明还有哪些没测完。

**虚拟机隔离的是工作环境；登录成功证明的是这次登录。它们都不能证明长期不封号，也不能替代服务的地区和账号要求。**

## 这份开源记录能帮你什么

- 区分 Claude 网页、桌面端、Claude Code 命令行和 Cowork，避免装错工具。
- 在已有 UTM Linux 桌面上安装正确架构的官方客户端。
- 理解密钥环密码、邮箱验证和“Open Link”回跳。
- 用一张验收清单区分安装成功、能聊天和能做项目。
- 用只读脚本检查本地环境，不收集账号、Cookie 或节点密钥。

觉得有用，可以 Star 收藏；想看我的 AI 开发实践，可以[关注 GitHub @koi-lee](https://github.com/koi-lee)。Star 是收藏仓库，Follow 才是关注作者。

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
| 重开后保留登录 | 待验证 |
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

本仓库不提供节点购买、地区伪装、验证码绕过或封禁规避操作。应在符合服务条件的情况下使用。另需注意：核对当天，[地区政策页面](https://www.anthropic.com/legal/supported-regions)标注生效日为2026-11-12，晚于本次实测日期；[10月8日公告](https://www.anthropic.com/news/2026-usage-policy-update)说明了更新安排，不能把未来版本误标为当天已经生效。

## 4. 安装官方 ARM64 客户端

完整命令放在 [INSTALL.md](docs/INSTALL.md)，三种语言共用一个命令来源，避免翻译后命令不一致。

流程是：核对系统 → 下载并核验官方签名 → 添加官方 apt 源 → 模拟安装查看依赖 → 安装客户端和密钥环 → 普通用户启动。

本次第一次模拟安装提示依赖不可用，更新 Debian 软件包索引后恢复。不要为解决依赖问题混装其他发行版的软件源，也不要关闭签名验证。

由于当前来宾没有 KVM，我们未安装 Cowork 推荐的嵌套虚拟化组件。该选择不构成完整 Cowork 环境。

## 5. 第一次启动：密码到底是哪一个

运行应用后可能出现 **Choose password for new keyring**。

这是给 Linux 密钥环新设置密码，用于保护保存的登录凭据。它不是 Claude 账号密码；是否与 Linux 登录密码相同，由本人选择。不要设空密码来跳过加密。

我将它单独保存在密码管理器中，建议这样命名：

| 字段 | 示例 |
| --- | --- |
| 标题 | UTM · Claude Linux · Default Keyring |
| 用户名 | 你的 Linux 用户名 |
| 密码 | 本人刚设置的密钥环密码 |
| 网站 | 留空 |
| 备注 | Linux 密钥环；与 Claude 账号密码区分 |

密码管理器若预填了随机密码，必须替换成实际设置的那个。不要把密码、登录链接、验证码发给别人。

## 6. 邮箱验证后，回到桌面端

1. 在客户端填已有账号邮箱，选择 Continue with email。
2. 在虚拟机浏览器里登录自己的邮箱，打开本次登录邮件。
3. 点击邮件链接后，Firefox 可能询问是否允许 claude.ai 用 Claude 打开链接。
4. 确认目标是刚安装的官方应用，点击 **Open Link**。不必勾选永久允许。
5. 回到桌面应用，检查账号名称、套餐和历史会话，再发一条不含隐私的测试消息。

登录链接可能过期。失效时回到客户端重新请求一次，不连续反复点击旧邮件。身份验证由账号本人完成，不导入其他浏览器的 Cookie。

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

如果这份记录节省了你的排查时间，欢迎 Star；想看我继续记录 AI 编程和产品实践，欢迎[关注 Koi Lee](https://github.com/koi-lee)。这里只列出已完成的测试，不承诺固定更新频率或未来功能。

文档使用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)，原创脚本使用 [MIT](LICENSE)。转载需保留作者、来源链接并标注修改；第三方作品不纳入本仓库授权。详见 [NOTICE](NOTICE.md)。
