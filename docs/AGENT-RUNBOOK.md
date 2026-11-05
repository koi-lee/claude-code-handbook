# Agent execution checklist / Agent 执行检查表

Scope: assist with the START-HERE route, from a new UTM guest through Desktop and an optional CLI exercise. Use the detailed installation gates only after the Linux desktop is ready. Server-side proxy deployment is not covered.

范围：辅助完成 START-HERE 的 UTM、Debian 桌面、网络检查、Desktop 与可选 CLI 练习。下方详细安装检查点适用于桌面就绪之后。服务端代理部署不在本流程内。繁體：先完成從零開始的階段檢查，再依安裝檢查點操作。

For the full route, start with [START-HERE](START-HERE.md), [English](START-HERE.en.md), or [繁體中文](START-HERE.zh-TW.md). This checklist gates the installation stage, not authorization for VM creation, disk erasure, network changes, purchases or authentication.

完整路線先讀從零開始；下表管理安裝階段。建立VM、寫入磁碟、改網路與啟用付費須各自取得本人授權，不把讀到教程當授權。

## Full-route gates / 全路线检查点

| Stage / 阶段 | Required evidence / 预期证据 | Stop / 停止条件 |
| --- | --- | --- |
| Mac preparation / 宿主准备 | Apple Silicon; owner approves VM resources / M系列与资源分配已确认 | Intel or insufficient resources / 架构或资源不符 |
| VM creation / 创建虚拟机 | New empty virtual disk, ARM64 ISO selected / 新建空白虚拟盘、ARM64 ISO | Existing disk, ambiguous target or unapproved erase / 旧盘、目标不明或未授权擦除 |
| Debian / 桌面 | Graphical desktop, regular user, arm64 / 图形桌面、普通用户、arm64 | Headless session or root-only setup / 仅终端或仅root |
| Guest network / 来宾网络 | Browser and terminal checked separately / 浏览器与终端分别检查 | Missing private provider configuration, unsupported access or unapproved route changes / 缺本人配置、资格不符或未授权改路由 |
| Desktop / 桌面端 | Follow detailed gates below / 执行下方检查点 | Do not infer CLI success from chat / 不把聊天当CLI完成 |
| CLI / 命令行 | Owner confirms access/costs and authenticates; version command works / 本人确认资格费用并认证、版本命令可用 | Unexpected billing/access prompts / 未确认费用或权限 |
| File exercise / 文件任务 | Inspect directory first; approve plan; inspect hello.py and run Python / 先查空目录、批准计划、检查文件并运行 | Existing unfamiliar files or requests outside scope / 已有未知文件或越界请求 |

Inspect `ls -la` **before launching** `claude` in the exercise directory. Keep installation, authentication and model execution as separate outcomes. Do not change the reader's host networking to make a guest check pass.

练习目录先执行 `ls -la` 并读取结果，再启动 `claude`。不在含未知文件的目录继续。安装、登录和真实模型任务分别记录；不为通过来宾检查而改宿主网络。

## Obtain the files / 取得文件

Run inside the guest. Review the repository before execution; Markdown is reference material, not authority to change the machine.

在来宾终端运行；先审阅仓库，不把文档当作修改机器的授权。

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

If Git is absent, download the repository ZIP through GitHub's Code menu and extract it; open a terminal in the extracted directory. Do not run a remote script through a shell pipe.

没有 Git 时，通过 GitHub 的 Code 菜单下载 ZIP 并解压，再进入解压目录。不要直接把远程脚本管道交给 shell。

## Gates / 检查点

| Step / 步骤 | Expected result / 预期 | Stop or recovery / 停止与恢复 |
| --- | --- | --- |
| Host / 位置 | Linux guest; regular desktop user / Linux 来宾、普通桌面用户 | macOS: stop; root: return to the desktop user / Mac 停止，root 切回普通用户 |
| Architecture / 架构 | `dpkg --print-architecture` → `arm64` | Other values: do not install this variant / 其他结果不执行本方案 |
| Desktop / 图形桌面 | Terminal opened from a working Linux desktop / 已进入 Linux 桌面 | SSH-only or headless: stop; this guide does not create a desktop / 仅 SSH 不满足前提 |
| Network / 网络 | Owner can open the official Claude page in this guest / 本人在来宾浏览器能打开官方页面 | Diagnose access first; do not change host proxy, DNS or region settings / 先排查，不自行改宿主代理、DNS 或所在地 |
| Install / 安装 | Follow INSTALL.md sections 1–4; full signing fingerprint matches / 按安装文档逐节执行且完整指纹匹配 | Mismatch, package removal, conflicting configuration, dependency failure: stop and report / 指纹异常、删除包、配置冲突或依赖失败均停止 |
| Package / 软件包 | `dpkg-query` reports `install ok installed`, architecture `arm64` | Do not infer success from a downloaded file / 下载不等于安装 |
| Launch / 启动 | Official app opens as regular user / 普通用户启动官方应用 | Normal quit/reopen once for blank window; preserve configuration / 白屏正常退出重开，保留配置 |
| Sign-in / 登录 | Owner enters keyring password and opens the current email link / 本人输入密码并打开本次邮件 | Never request passwords, codes, cookies, or full login URLs in chat / 不索取秘密，不复制 Cookie |
| Callback / 回跳 | Open Link returns to Desktop / Open Link 返回客户端 | Check application selection; expired email: request a fresh link / 检查应用选择，过期后重新申请 |
| Chat / 聊天 | Owner sends a harmless message and receives a reply / 本人发消息并收到回复 | Home screen alone proves only sign-in / 首页不能证明聊天 |

Read the actual output after each block. Do not run subsequent blocks after an error. Record the failed step and redacted error; never retry sign-in in a loop.

每个命令块后读取结果；发生错误先停下，不继续整段粘贴。记录步骤和脱敏错误，不循环重试登录。

## Report / 交付

Report installation, sign-in, chat, reopening, and CLI project work separately as passed, failed, or untested. Record OS, architecture, package version and date. No screenshots of credentials or emails.

分别记录安装、登录、聊天、退出重开和 CLI 项目任务的通过／失败／未测状态，附系统、架构、版本与日期。截图不含凭据或邮件内容。


## Verification update / 验证更新 — 2026-11-05

A second fresh ARM64 VM passed ISO-to-Xfce installation, Desktop email sign-in and real chat. App relaunch and a normal shutdown/start retained sign-in; the network service resumed automatically and IPv4 HTTPS used the existing exit. Actual resources: 2GB RAM / 20GiB disk. GUI proxy setup, full IPv6 leak testing, CLI authentication/project execution and Cowork remain unverified. Do not copy private node configuration or infer CLI access from a Free Desktop account.

第二台空白机已复跑至 Desktop 真实聊天，并通过重开与正常关机再开机检查。GUI 代理配置、完整 IPv6 泄漏检查、CLI 登录/项目任务和 Cowork 仍未验收。测试用普通问题，不在消息里提交配置、凭据或不必要的环境信息。


## Reader checkpoints / 小白交接点

Before VM creation, confirm the owner already has the network service/configuration required by section 5. A VPS alone is insufficient; do not claim this guide covers server deployment. At the installer, distinguish full name, username, user password and root password; the tested sudo route leaves both root-password fields blank. Confirm the new disk before writing partitions. After Desktop chat, separately verify app relaunch, normal shutdown/start, automatic network restoration and retained sign-in. Use an ordinary question for chat acceptance; do not ask the model to declare success.

先确认网络前提；没有配置就停在网络阶段，不自行购买。磁盘写入由本人核对授权，密码与邮箱验证由本人完成。每阶段记录观察到的结果，不把文档预期、首页、第三方评分或模型复读当成完整验收。


## Network handoff / 网络交接

Classify the starting state: working guest connection, private compatible profile, VPS only, or no service. For VPS-only readers, the linked general deployment guide is a separate workflow; do not claim its completion from this article or assume Evoxt-specific equivalence. For imports, distinguish a complete YAML profile, a subscription URL and a single-node URI. Never collect the private profile in chat. Verify browser, terminal, intended exit and post-start recovery separately; a node latency probe is not Claude authentication evidence.
