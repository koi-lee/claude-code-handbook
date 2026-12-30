# 新手小白如何在 Mac 上科学使用 Claude Code

> **2026-12-21 网络实测**　Mac 仅开 TUN，系统代理关闭。首台 UTM 固定 Evoxt 吉隆坡，重启 Clash 后已在来宾核对 IP Coffee 和终端出口，Claude Code 返回 `RESTART_OK`。未测试整台 Mac 重启。旧节点及未登录描述仅代表当时状态。详见[公开网络复验记录](NETWORK-VERIFICATION.md)。

作者：[Koi Lee](https://github.com/koi-lee) · 公开版整理：2026-12-30 · 文档许可：[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

本文保留历史实测日期和当时 CLI 版本，不将其标为当前最新版。安装、认证和代理变量已于 2026-12-30 对照官方文档；本轮只整理文档，未重新调用模型。

**2026-12-27 后续网络决定**：Mac、OPPO 和 iPhone 已分别验证国内网站直连、国外经吉隆坡。UTM 的同类分流更新暂缓，不能套用手机或 Mac 的验收结论。下方单节点 YAML 是独立测试示例，会让匹配流量全部走该节点，不能覆盖已有的日常分流配置。

12 月 3 日，Mac 主账户用 Firefox 授权 Claude Code 2.1.333，终端显示 Pro 并在 21:14 收到 `OK`。

## 新手从这里开始

Claude Code CLI 是在终端里使用的 Claude。下面的命令都在你选定的 Mac 或虚拟机里运行；只有标明「在 VPS」的命令才在远程服务器上运行。

- **直接在常用 Mac 账号使用**：按下面的步骤准备连接、安装 CLI、登录并测试。
- **想先观察几天**：先在 [UTM 虚拟机](#继续使用-utm-时)里跑。确认重启、恢复连接和日常使用符合预期，再回常用 Mac 账号，从网络预检开始重新配置。虚拟机里跑通，只说明这台虚拟机当时可用。

**准备 Mac 和 Firefox**。已有正确账号会话可继续使用；需要避免误用另一账号时，可使用单独的浏览器会话。 macOS 13+、4 GB+ 内存，Intel x64 或 Apple Silicon。用同一个 Firefox 做检测和登录。IP Coffee 只验证当次网络，服务资格以 Anthropic 官方政策为准。 [官方系统要求](https://code.claude.com/docs/en/setup#system-requirements) · [Anthropic 支持地区政策](https://www.anthropic.com/legal/supported-regions)

### Claude Code 使用流程图

```mermaid
%%{init: {"flowchart": {"nodeSpacing": 24, "rankSpacing": 24, "padding": 8}}}%%
flowchart TD
    A{在哪里使用？} -->|直接使用| M[常用 Mac 账号]
    A -->|先试几天| V[UTM 虚拟机内]
    M --> N[步骤一 · 连接节点]
    V --> N
    N --> C{Firefox 和终端出口都符合预期？}
    C -->|否| F[检查节点、代理端口和 Firefox 设置]
    F --> C
    C -->|是| S[步骤二 · 登录 Claude，确认账号有 CLI 权益]
    S --> T[步骤三 · 安装并启动 CLI，用同一账号授权]
    T --> Q[在 Claude Code 输入框发送「请只回复 OK」]
    Q --> R[收到 OK，当前环境验证通过]
    R -.->|从 UTM 转到常用 Mac 时重新验证| M
```

### 步骤一：准备 VPS 和网络连接

Mac 是你操作的电脑，UTM 是可选的练习环境，VPS 提供网络出口。已有节点可跳过购买。

需要自建节点时，从 [Evoxt 开通到 Mac 连通](#从-evoxt-开通到-mac-连通) 开始。已有节点配置，从该节第 4 步导入；当前设备已经连好节点，直接做[浏览器与终端预检](#预检和启动的顺序)。保留脚本默认的 `action=check`，看到「终端出口已核对」后回到步骤二。

### 步骤二：注册或登录，试用后按需订阅

用本人能长期收信的邮箱，已有账号沿用原邮箱。邮箱服务商本身不能证明账号资格或安全性。 [Claude 官方登录页](https://claude.ai/login) · [Claude 邮箱登录说明](https://support.claude.com/en/articles/13189465-log-in-to-your-claude-account)

个人实测中，我们先核对出口，在 Claude 网页免费版试用了一周，再用同一账号订阅 Pro、登录 CLI；这不是官方要求的等待期。网页版免费聊天与 CLI 权益不同，按官方当前说明确认账号资格及计费方式。已有符合条件的订阅可以直接去步骤三。 [Claude 官方订阅说明](https://support.claude.com/en/articles/8325609-how-do-i-sign-up-for-the-pro-plan)

### 步骤三：安装 CLI、授权并验证

用同一个账号授权 CLI，在 Claude Code 的 `>` 输入框发送「请只回复 OK」。看到它回复 `OK`，这台机器就跑通了。 [安装和授权步骤](#换机与首次使用)

想让 Agent 协助，复制 [交给你的 Agent](#交给你的-agent) 里的指令。

**验收范围**：收到 `OK` 仅说明当次认证及最小模型请求成功，不代表已完成真实项目文件任务、长期稳定性或持续断线阻断验收。

## 每次启动与换机后的复验

- **启动或续用前**，在实际使用的 Mac 或 UTM 内刷新 [IP Coffee](#ip-coffee-查询与结果核对)，核对浏览器和终端出口。
- **登录状态**用 `claude auth status` 核对，能收到回复才算模型请求通过。分享状态截图前遮盖账号信息。
- **换网、换机或重启后**，复查出口、登录状态和实际回复。代理由独立窗口启动时，使用期间保持窗口打开。
- **出现断线或出口变化**，暂停请求，重新预检。持续断线阻断尚未验收。

## 换机与首次使用

1. **安装并启动 CLI。** 完成网络预检、确认账号有 Claude Code 权益后，在目标机器的终端重新运行[预检脚本](#预检和启动的顺序)，把开头的 `action=check` 改为 `action=start`。脚本会再次核对出口，按需安装 CLI，显示版本号并在新的空目录中启动。 [官方安装说明](https://code.claude.com/docs/en/setup)
2. **用 Firefox 授权。** Firefox 是本次实测使用的浏览器，并非官方强制要求。 选 `Claude account with subscription`，保留原终端。如果链接打开在其他浏览器，把本次链接移到 Firefox。终端显示 `Login successful` 后按回车，读完安全提示再继续。 [Claude Code 官方认证说明](https://code.claude.com/docs/en/authentication)

   - 如果启动后直接进入对话框，在 Claude Code 里输入 `/status` 核对账号和订阅。账号正确就直接验证首次请求；账号不符先退出本次测试，核对当前用户环境。
   - 如果官网登录页要求**邮箱验证码**，按该页面提示填写。
   - 如果浏览器显示 **Authentication code** 并提示粘贴到 Claude Code，将本次完整授权码粘到**发起登录的终端**的 `Paste code here if prompted >` 后，按回车。授权码和授权链接只在本机使用。
   - 如果浏览器显示无法连接 `localhost`，先看原终端。终端已显示 `Login successful` 就继续。若仍在等待，按浏览器或终端给出的手动授权提示继续。会话已结束或授权已过期时，从 CLI 重新发起。

   ![使用 Claude Pro 等订阅时，选择第 1 项。](../assets/mac-claude-code/03-选择订阅登录.png)

   ![终端显示 Login successful 后按回车，截图已遮盖账号邮箱。](../assets/mac-claude-code/04-终端授权成功.png)

3. **验证首次请求。** 主题可选 Auto，响铃可按 Esc 跳过。确认信任提示指向自己创建的空目录，再选 `Yes, I trust this folder`。本次 Pro 订阅实测的终端显示 Claude Pro；其他认证方式以自己的账号及计费状态为准。用过 API Key 时，先用 `/status` 核对认证方式，排查时只检查 `ANTHROPIC_API_KEY` 是否设置，避免输出值。在 `>` 输入「请只回复 OK」，看到 `OK` 即通过。 [官方认证说明](https://code.claude.com/docs/en/authentication)

   ![核对终端显示的是你创建的验收目录，再选择 Yes, I trust this folder。](../assets/mac-claude-code/05-信任验收目录.png)

   ![看到 Claude Pro 和模型返回 OK，确认订阅登录后的首次请求成功。](../assets/mac-claude-code/06-Claude-Pro首次回复.png)

## 收到 OK 后，可以试这两件事

- **先问一个不需要改文件的问题。** 例如在 `>` 后输入「用中文解释什么是 Git 分支，给我一个简单例子。请只解释，先不要运行命令」。正常看到解释后，再尝试打开自己信任的小项目。
- **第一次打开真实项目时，先请它读一份说明。** 例如「只查看 README，告诉我这个项目怎么启动，先不要修改文件」。需要执行命令时，先看清请求的操作和目标目录。如果任务跑偏，可按 `Ctrl+C` 中断后再说明要做什么。 [Claude Code 交互操作](https://code.claude.com/docs/en/interactive-mode)

## 接入专用网络

### 我们用的 VPS

实测用 **Evoxt 吉隆坡 VPS + Hysteria2 + Clash Verge / Mihomo**。IP Coffee 将其识别为机房 IP。机房、续费、流量和 UDP 支持以选购时为准。

### 从 Evoxt 开通到 Mac 连通

吉隆坡现有节点接入 Mac 已实测。以下新购 VPS 的部署步骤依据官方文档，尚未在空白实例上完整复跑。 [Anthropic 支持地区政策](https://www.anthropic.com/legal/supported-regions)

这条自建路线需要能管理 DNS 的域名。手上已有可导入的节点配置，可以直接到第 4 步。

1. **开通 VPS。** 登录 [Evoxt 开通入口](https://console.evoxt.com/)，选「部署 → 虚拟机」。按库存选机房，本文用过 VM‑0.5、Ubuntu 24.04 x64、1 台、月缴。核对流量和总价后下单。到 [虚拟机仪表板](https://console.evoxt.com/dashboard.php#vms) 确认「活跃」及公网 IP。 [Evoxt 官方部署说明](https://evoxt.com/guides/how-to-deploy-a-evoxt-vm-with-10-simple-steps/)
2. **首次登录。** 找到公网 IP 对应的开通邮件，在 Evoxt「控制台 → 打开控制台」输入邮件里的用户名和初始密码。密码无回显。进入后用 `hostname` 核对机器，运行 `passwd` 改初始密码。可以直接留在网页控制台完成下一步。如改用 Mac 的 SSH，先在 VPS 控制台运行 `for key in /etc/ssh/ssh_host_*_key.pub; do ssh-keygen -lf "$key"; done`。首次连接时，按 SSH 显示的密钥类型核对对应指纹。 [Evoxt 官方登录说明](https://evoxt.com/linux/how-to-connect-to-a-linux-vps-linux-vm/)
3. **部署 Hysteria2。** 在管理你域名 DNS 的平台打开「DNS 记录 → 添加记录」。例如你拥有 `example.com`，想用 `hy2.example.com` 做节点，类型选 `A`，主机记录填 `hy2`，记录值填 Evoxt 仪表板上这台 VPS 的公网 IPv4，TTL 保持默认。使用 Cloudflare 时选「仅 DNS」。

   保存后，在 Mac 终端运行 `dig +short A hy2.example.com`（换成你自己的完整节点域名）。返回的 IP 与 VPS 公网 IPv4 一致就继续；结果为空或仍是旧 IP，先核对记录，等 DNS 更新后再查。

   在新 VPS 的 root 终端运行 `bash <(curl -fsSL https://get.hy2.sh/)`。安装成功后运行 `nano /etc/hysteria/config.yaml`，把安装器生成的示例替换为下方内容，填入自己的域名、邮箱和独立强密码。按 Ctrl+O、回车保存，再按 Ctrl+X 退出。

   ```yaml
   listen: :443
   acme:
     type: http
     domains:
       - hy2.example.com
     email: you@example.com
   auth:
     type: password
     password: "换成你生成的强密码"
   ```

   在 Evoxt 实例的「防火墙」检查 UDP 443 入站，系统防火墙如果启用，也要允许同一端口。此示例选用 HTTP 验证，签发和续期需要公网 TCP 80 能访问这台 VPS。同步检查云端和系统防火墙，并保留现有 SSH 规则。启动后先看服务状态和近几行日志：

   ```bash
   sudo systemctl enable --now hysteria-server.service
   sudo systemctl status hysteria-server.service --no-pager
   sudo journalctl -u hysteria-server.service -n 30 --no-pager
   sudo ss -lun 'sport = :443'
   ```

   看到 `active (running)` 和 UDP 端口监听后再配客户端。证书报错先查域名解析、验证端口和证书日志；客户端超时再查云防火墙、系统防火墙及 UDP 端口。 [Hysteria2 安装脚本](https://v2.hysteria.network/docs/getting-started/Server-Installation-Script/) · [服务端配置](https://v2.hysteria.network/docs/advanced/Full-Server-Config/#tls)
4. **导入 Mac。** 新 Mac 先从[官方 Releases](https://github.com/clash-verge-rev/clash-verge-rev/releases) 下载对应芯片的 macOS 安装包（Apple Silicon 选 arm64 或 aarch64，Intel 选 x64）。打开 Clash Verge Rev，在「订阅」新建本地配置或拖入 YAML，启用后到「代理」核对节点。服务端域名、UDP 端口、认证密码和 TLS 域名要对应，保持证书验证开启。在「设置」查 **Mac 本地混合端口**，供 Firefox 和终端使用。 [Clash Verge Rev 本地配置导入](https://www.clashverge.dev/guide/profile.html) · [Mihomo Hysteria2 节点字段](https://wiki.metacubex.one/config/proxies/hysteria2/)

   如果手上只有服务端参数，可以在本机把下面的示例保存为 UTF‑8 的 `evoxt-test.yaml`。替换域名和密码，确保示例混合端口未被占用。切换 Clash Verge Rev 的活动配置可能影响正在使用同一代理的应用，尤其在系统代理或 TUN 已开启时。如果需要保留当前线路，先在独立 UTM 来宾中配置和测试。

   ```yaml
   mixed-port: 18968
   allow-lan: false
   mode: rule
   proxies:
     - name: Evoxt-Test
       type: hysteria2
       server: hy2.example.com
       port: 443
       password: "填入服务端的 Hysteria2 密码"
       sni: hy2.example.com
       skip-cert-verify: false
   rules:
     - MATCH,Evoxt-Test
   ```

   使用这份单节点示例时，配置的规则已经指定 `Evoxt-Test`。保持系统代理和 TUN 的原有设置，在 Firefox 和终端里显式使用本地混合端口即可。遇到 TLS 错误先核对域名和证书；节点已启用但终端提示连接本地端口失败时，先回 Clash Verge Rev 核对配置和混合端口，再继续。

### 预检和启动的顺序

1. **启动本机代理。** 监听 `127.0.0.1`，使用客户端实际混合端口。历史实测主账户用 `18968`，第二账户用 `18967`；这些不是默认端口，以你当前客户端显示为准。 [Claude Code 网络配置](https://code.claude.com/docs/en/network-config)
2. **用实际登录的 Firefox 做 [IP Coffee 查询](#ip-coffee-查询与结果核对)。** 代理启动后刷新检测页，核对浏览器出口，再继续终端预检。
3. **复制下方整段到终端。** 首次使用保留 `action=check`，只检查出口。准备好授权 CLI 后，将其改为 `action=start` 再运行一次。 先在文本编辑器里改两处：把 `proxy_url` 里的端口换成客户端显示的混合端口，把 `expected_ip` 的值换成预期出口地址（本文单台 VPS 部署用 Evoxt 仪表板显示的公网 IPv4）。保留引号，只改变量赋值那一行。出口不符或下载失败时脚本会退出。代理变量只在此次启动的子 Shell 内生效。

   ```bash
   (
     action=check
     proxy_url='http://127.0.0.1:18968'
     expected_ip='替换为节点的预期公网 IP'
     if [ "$expected_ip" = '替换为节点的预期公网 IP' ] || [ -z "$expected_ip" ]; then
       printf '%s\n' '请先填写预期公网 IP。' >&2
       exit 1
     fi

     unset ALL_PROXY all_proxy
     export HTTP_PROXY="$proxy_url" HTTPS_PROXY="$proxy_url"
     export http_proxy="$proxy_url" https_proxy="$proxy_url"
     export NO_PROXY='localhost,127.0.0.1,::1' no_proxy='localhost,127.0.0.1,::1'

     actual_ip=$(curl -q -fsS --max-time 12 --noproxy '' --proxy "$proxy_url" https://api.ipify.org) || exit 1
     if [ "$actual_ip" != "$expected_ip" ]; then
       printf '出口不符。预期 %s，实际 %s。\n' "$expected_ip" "$actual_ip" >&2
       exit 1
     fi
     printf '终端出口已核对：%s\n' "$actual_ip"

     case "$action" in
       check) exit 0 ;;
       start) ;;
       *) echo "请将 action 设为 check 或 start。" >&2; exit 1 ;;
     esac

     export PATH="$HOME/.local/bin:$PATH"
     if ! command -v claude >/dev/null 2>&1; then
       installer=$(mktemp "${TMPDIR:-/tmp}/claude-code-install.XXXXXX") || exit 1
       trap 'rm -f "$installer"' EXIT
       curl -fsSL https://claude.ai/install.sh -o "$installer" || exit 1
       bash "$installer" || exit 1
     fi
     command -v claude >/dev/null 2>&1 || { echo "安装结束但找不到 claude，请检查安装器输出和 ~/.local/bin。" >&2; exit 1; }
     claude --version || exit 1

     test_dir=$(mktemp -d "${TMPDIR:-/tmp}/claude-code-qa.XXXXXX") || exit 1
     cd "$test_dir" || exit 1
     claude
   )
   ```

4. **保持代理运行。** 如有独立代理窗口，使用期间保持打开。换网后重新预检。

   ![终端提示端口连接成功后，保持预检窗口打开，终端出口地址已遮盖。](../assets/mac-claude-code/01-代理终端预检.png)

### IP Coffee 查询与结果核对

1. Firefox「设置 → 常规 → 网络设置」填写本地 HTTP 代理地址和混合端口，HTTPS 用同一代理。`localhost`、`127.0.0.1`、`::1` 保持直连。用同一窗口打开 [IP Coffee](https://ip.net.coffee/claude/)。
2. 对照顶部三项出口和终端预期 IP。实测三项均为吉隆坡。出口不符时先检查 Firefox 代理和本地端口。
3. 在「设备信息」核对系统时区和浏览器语言，并与 IP 出口地区对照。比如吉隆坡使用 UTC+8；浏览器语言按自己的使用习惯设置，中文和英文都可能出现在同一地区。
4. 检查 DNS 和 WebRTC。空白或失败记为未验证。「已禁用或无泄露」是页面状态，需要 UDP 时单独测试。
5. 换网或重启代理后刷新页面，等结果更新再对照。 [Firefox 连接设置](https://support.mozilla.org/en-US/kb/connection-settings-firefox)

![Firefox 检测页的出口卡片与 DNS、WebRTC 检测，公网地址已遮盖。](../assets/mac-claude-code/02-Firefox出口与泄露检测.png)

*本次 Firefox 实测。截图保留了出口地区及 DNS、WebRTC 状态，公网地址已遮盖。*

![主账户 IP Coffee 实测截图，保留出口地区、DNS、WebRTC、时区和浏览器语言](../assets/mac-claude-code/07-IP-Coffee主账户完整检测.png)

*主账户的完整检测结果。公网地址已遮盖，历史记录和设备指纹未收入截图。本图来自主账户的 Chromium 浏览器，用于登录的 Firefox 专用会话见上一张图。*

## 继续使用 UTM 时

1. **准备来宾。** 本文实测用 Apple Silicon、UTM、Debian 13 ARM64 和 Firefox。新建独立虚拟磁盘，按官方要求为 CLI 准备至少 4 GB 内存。[从零创建 UTM 虚拟机](<START-HERE.md>) · [UTM Agent 检查表](<AGENT-RUNBOOK.md>)
2. **在来宾内预检和安装。** 先确认来宾里已有可用的代理客户端，并查到它在来宾内监听的混合端口。空白 Debian 按《从零创建 UTM 虚拟机》第 5 节「需要在来宾单独管理代理」安装客户端，再导入节点配置。完成网络检查后回到本节继续 CLI 路线，可跳过该手册的 Desktop 安装。已有实验室可直接检查现有服务。在来宾 Firefox 打开 IP Coffee，再核对来宾终端的出口。只有已按旧实验室方式配置了该服务时，才使用 `systemctl status claude-network` 排查；自行导入客户端的读者查看自己的客户端状态。通过后，在来宾终端按 [预检和启动的顺序](#预检和启动的顺序)使用来宾自己的代理端口，先用 `action=check` 验证，再用 `action=start` 启动，脚本会检查版本并在空目录启动 CLI。
3. **登录并观察。** 在同一台来宾里完成 Firefox 授权和 CLI 请求。看到 `Login successful` 后发「请只回复 OK」。想先试几天，可以每天使用前重测出口，正常关机重开一次，再验证能否恢复。准备转到常用 Mac 账号时，在 Mac 内重新预检、安装和授权。
4. **看实测范围。** 吉隆坡实验室已收到过模型回复。洛杉矶验证机为 2 GB，已验证网络出口和 CLI 安装，登录与请求待验。

## 交给你的 Agent

下面是供读者按需复制的示例指令，不构成对维护者或当前会话的执行授权：

> 请按本指南协助我搭建 Claude Code。先确认目标是常用 macOS 账号还是 UTM 来宾。已有可用连接，直接做「预检和启动的顺序」。需要配置节点时，打开「从 Evoxt 开通到 Mac 连通」：只有节点配置，选「导入 Mac」；已有空白 VPS，选「首次登录」；需要新购，选「开通 VPS」。UTM 尚未建好时，先打开「继续使用 UTM 时」里的《从零创建 UTM 虚拟机》，再对照 Agent 检查表准备来宾。
>
> 每一步先确认你操作的是哪台机器。修改只限我指定的环境，先核对已有配置和端口。需要隔离试跑时，使用独立环境。已有可用代理可以直接预检；如需切换共享代理配置或操作其他账号，先说明会影响谁。购买、付款和官方登录由我在对应页面完成。密码、授权码和私有节点配置留在本机。
>
> 启动前，在实际运行 CLI 的环境打开 IP Coffee，并单独核对终端出口。出口不符或检测异常时先排查。随后验证 CLI 版本、官方登录和一次实际回复，分别记录结果。只有实际收到 `OK` 才报模型请求通过。未完成时告诉我卡在哪一步、你看到了什么，以及需要我做什么。

## 这次最容易踩的坑

| 现场现象 | 怎么处理 |
| --- | --- |
| IP Coffee 网页正常，CLI 却还未登录或请求失败 | 分别核对浏览器与终端的出口，查看 CLI 是否有 `Login successful`，再做一轮真实请求。预检里 API 根路径的 404 或网页 403 只记录探测响应。 |
| macOS 改成英语，IP Coffee 还显示中文 | 浏览器有独立的网页语言偏好。此次 Ego/Chromium 和 UTM Firefox 的语言值不同，吉隆坡出口和时区仍一致。 |
| 点了双击脚本，找不到输入提示 | 在终端菜单「窗口」里找对应脚本。节点采用隐藏输入，粘贴后屏幕为空属正常。代理启动后保持预检窗口打开。 |
| 日常网络仍能用，专用验收要结束 | 先退出 Claude Code 测试会话，再按预检窗口提示停止本次代理。 |

下载后离线阅读时，请保留仓库的 `docs/` 和 `assets/` 相对位置，或直接下载本仓库的 ZIP。

## 交流与订阅

作者与维护入口：[Koi Lee 的 GitHub](https://github.com/koi-lee)。

如果你也用 Google Antigravity，可以看看我们做的浮墨邮局。网站整理公开的额度重置公告，按需开启浏览器提醒。 [AntigravityResets](https://antigravityresets.com/) · [订阅提醒](https://antigravityresets.com/notifications.html)
