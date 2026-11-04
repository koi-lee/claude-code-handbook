# Mac 上用 Claude 總遇到連線問題？從零建立獨立使用環境

[简体中文](START-HERE.md) · [English](START-HERE.en.md) · [實測記錄](../README.zh-TW.md)

在大陸使用 Claude，遇到地區限制提示或連線問題，又不想反覆改動 Mac 的日常設定？

這份教學帶你從零準備獨立 Linux 工作臺，分別管理網路、應用程式和登入狀態。完成後，應能檢查各個入口的連線、安裝與登入 Desktop，並在具備 Claude Code 使用資格時完成第一個檔案任務。

我先前收到過「所在國家或地區不受支援」的提示。逾時、地區限制與帳號暫停須分開排查；虛擬機器不改變服務資格，也不保證不封號。

**驗證範圍**：既有 Debian ARM64 虛擬機器已完成 Desktop 安裝、登入與聊天。以下 ISO 圖形安裝路線依官方文件整理，尚未在第二台空白虛擬機器完整重跑；CLI 登入和專案任務也尚未驗證。

## 0. 選擇目標

聊天可先用網頁；需要獨立視窗再裝 Desktop；要讀寫程式專案則使用 CLI。三者資格分開確認，Free 聊天不等於能使用 CLI，不自動開通付費。

Mac 蘋果選單 → 關於這台 Mac：確認為 Apple M 系列。為本例預留 4GB 記憶體、32GB 虛擬磁碟及額外下載與成長空間。Intel Mac、Windows、無桌面伺服器不照抄本 ARM64 路線。

準備本人信箱、符合服務條件的帳號及可用且獲准的網路。地區不支援或帳號暫停時使用官方支援；虛擬機器不改變資格。

### 先看懂用詞與路線

**宿主機**是日常使用的 Mac；**來賓**是 UTM 裡的 Linux，有自己的終端及檔案。**Desktop** 是獨立視窗應用程式；**CLI** 是在專案終端執行的 `claude` 命令。**網路設定檔**來自本人服務商，不是 Claude 帳號，也不是買 VPS 就自動具備。

首次安裝按第 1–6 節完成桌面聊天；只想寫程式，可完成第 5 節網路檢查後直接到第 7 節，Desktop 並非 CLI 的前置相依項目。已有 Linux 桌面從第 4 節開始。沒有可用網路服務先處理第 5 節前提，不重複登入。

程式碼區塊只複製內容，不複製 bash 標籤；每段執行後先看結果，不整篇貼入。密碼由本人在本機填寫。


## 1. 在 Mac 下載

從 [UTM 官網](https://mac.getutm.app/)安裝 UTM，從 [Debian netinst](https://www.debian.org/distrib/netinst)選 **arm64 netinst ISO**。勿選 amd64 或 qcow2 雲端映像。Mac 終端執行 `shasum -a 512` 後接 ISO 路徑，與官方 SHA512SUMS 核對；不一致先停下。

[UTM Debian 文件](https://docs.getutm.app/guides/debian/)含舊版及 Rosetta 資訊，本路線使用原生 ARM64，不啟用 Rosetta。

## 2. 在 UTM 建立虛擬機器

點 + → Virtualize／虛擬化 → Linux，掛載 ISO。使用 QEMU 路線，若有 Use Apple Virtualization 選項，本路線不勾選。配置 4096MB 記憶體、2 核、32GB 磁碟，命名 `Claude Workspace`。先不設共用資料夾，網路保留預設 NAT／共用類型，不開橋接或公開連接埠轉送。

啟動應進入 Debian 安裝選單。若黑畫面或進 UEFI Shell，先關機核對架構、ISO 及開機順序，不重複建立機器。

## 3. 安裝 Debian 桌面

按 [Debian 安裝手冊](https://www.debian.org/releases/stable/arm64/ch06s03.en.html)選語言、實際所在地、鍵盤。主機名稱可填 `claude-workspace`，家用環境的網域通常可留空。

採 Debian 一般使用者 sudo 路線時，root 密碼留空，再建立本人使用者及密碼。若設定 root 密碼，先由管理員安排 sudo，勿直接用 root 執行 Claude。

**分割磁碟前核對**：引導式使用整顆磁碟僅限這台新虛擬機器的空白虛擬盤，容量約 32GB。若看到既有資料或不認識的磁碟，停止；本文不授權抹除實體磁碟或既有虛擬機器。

選可達的 Debian 鏡像；沒有已設定的 HTTP 代理就留空。軟體選擇保留 Debian desktop environment、Xfce、standard system utilities，不需要遠端維護就不選 SSH server。完成開機載入程式後重啟；若又回安裝器，關機並在 UTM 退出 ISO 再啟動，不重新分割。

預期：登入後看到 Xfce 圖形桌面，而非只有終端。

## 4. 在 Linux 檢查環境

從 Applications 開啟 Terminal。貼上通常用 Ctrl+Shift+V，Mac 的 Command+V 不一定傳入來賓。

```bash
cat /etc/os-release
uname -m
dpkg --print-architecture
whoami
```

預期 Debian、`aarch64`、`arm64`、本人一般使用者名稱。接著：

```bash
sudo apt-get update
sudo apt-get install curl ca-certificates gnupg git python3 firefox-esr spice-vdagent
```

sudo 輸入 Linux 使用者密碼，不顯示字元是正常現象。錯誤後先停止，不關閉簽章驗證。[UTM Linux 支援](https://docs.getutm.app/guest-support/linux/)說明來賓整合，正常登出重登後檢查。

## 5. 在來賓管理網路

NAT 提供基礎連線，不保證獨立出口。Linux 的 `127.0.0.1` 是 Linux 自己，不是 Mac，勿直接抄宿主回環代理位址。

在 Firefox 開 Debian 官網及官方 Claude 頁面。兩者不通先查網卡與 DNS；只有 Claude 不通，查獲准路由及服務範圍；瀏覽器可達、終端不通，須另查終端路徑。

已有可用網路就直接繼續，不必買 VPS。**VPS 不是開機即用的代理**：還需要部署好的服務及私人設定。本文不附一鍵伺服器部署腳本或作者憑據。

可選圖形路線：從 [Clash Verge Rev Releases](https://github.com/clash-verge-rev/clash-verge-rev/releases)選 Linux ARM64 `.deb`。在 Linux 終端輸入 `sudo apt install ` 再接實際檔案路徑；勿選 x64、dmg 或用萬用字元安裝全部下載檔案。從應用程式選單開啟，於 Profiles／訂閱匯入本人設定，再到 Proxies／代理選節點。勿將訂閱網址或 YAML 上傳公開轉換站或 Issue。

系統代理僅涵蓋遵循它的程式。需要 TUN 時，按[專案服務說明](https://www.clashverge.dev/guide/term.html)在來賓安裝服務並啟用，再逐個入口檢查。先保留原設定；失敗時關閉剛啟用的 TUN 並看日誌，不改 Mac 代理、不盲目關 IPv6 或防火牆。原實測採獨立 Mihomo 服務，這條 GUI 路線尚未在該機重裝驗證。

僅限 CLI：來賓內已有 HTTP 監聽埠時，可於同一終端設定實際位址，例如 7890：

```bash
export HTTPS_PROXY=http://127.0.0.1:7890
export HTTP_PROXY=http://127.0.0.1:7890
export NO_PROXY=localhost,127.0.0.1
curl -I --connect-timeout 15 https://claude.ai
```

7890 是示例。依[官方網路文件](https://code.claude.com/docs/en/network-config)，CLI 支援 HTTP/HTTPS 代理，不直接支援 SOCKS；此設定不替 Desktop 配網。不要用 `curl -k`，403 不能直接當成封號。測試後可用 `unset HTTPS_PROXY HTTP_PROXY NO_PROXY` 清除這三項暫時變數。瀏覽器與終端分開檢查；第三方評分不能證明帳號安全。

## 6. 安裝與登入 Desktop

在 Linux 取得倉庫，已下載 ZIP 則進入解壓目錄即可：

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

依 [INSTALL.md](INSTALL.md)逐節安裝。提示金鑰環時由本人設定並保存 Linux 金鑰環密碼，並非 Claude 密碼。填本人信箱，在同一來賓瀏覽器開當次郵件，點 Open Link。

![Firefox 請求開啟 Claude](../assets/01-open-link.png)

![實際登入後的 Desktop 首頁](../assets/02-desktop-home.png)

核對帳號及方案，發送無隱私訊息並確認回覆。首頁只證明登入。正常退出重開，另驗登入保留；重開與冷啟動仍須本人實際驗收。

## 7. 可選：第一個 CLI 任務

依[官方 Quickstart](https://code.claude.com/docs/en/quickstart)整理，目前僅驗過 CLI 安裝，未驗登入及任務。先確認訂閱或 Console 資格和費用，不自動購買或啟用額外用量。

```bash
curl -fsSL https://claude.ai/install.sh -o /tmp/claude-code-install.sh
less /tmp/claude-code-install.sh
```

按 q 離開。審閱並同意執行官方安裝器後：

```bash
bash /tmp/claude-code-install.sh
```

按安裝器說明處理 PATH，重開終端執行 `claude --version`。找不到命令時查 `~/.local/bin/claude --version` 和安裝輸出，不用 sudo。原生安裝不必先裝 Node，詳[官方安裝文件](https://code.claude.com/docs/en/setup)。

```bash
mkdir -p ~/Projects/claude-first-task
cd ~/Projects/claude-first-task
ls -la
```

若目錄已有不認識的檔案先停下。由本人完成官方登入，閱讀目錄信任與權限提示，不跳過權限檢查，也不開放整台 Mac。

確認目錄為空後，啟動 CLI 並由本人依畫面提示登入：

```bash
claude
```

輸入：「只在當前目錄建立 hello.py，用 Python 標準庫印出 Hello, Claude。不要安裝相依套件、聯網或讀取其他目錄。先說明計畫，等我同意再寫入。」

批准後檢查並執行：

```bash
cat hello.py
python3 hello.py
```

預期 `Hello, Claude`。檔案存在、內容正確且執行成功才算完成任務；版本或登入不能代替。遇到額度、權限或費用提示先停下。

## 8. 日常使用、排錯及驗收

Mac 登入、Linux 登入、金鑰環和 Claude 不是同一密碼，分別保存。`~/Projects` 在 Linux 裡，不是 Mac 桌面。先以無隱私檔案測共用資料夾，再開放單一專案，勿共享整個家目錄、SSH 金鑰或密碼庫。

正常關閉 Linux，等 UTM 停止；縮小視窗不釋放執行中的記憶體。歷史上曾出現 reboot 卡住，強制斷電不是日常步驟。

反覆進入安裝器先退出 ISO；只有終端查桌面選擇；瀏覽器正常但 CLI 超時查終端代理／TUN；回跳失敗查應用程式與郵件有效期；聊天正常但 Code 不可用先查資格與 CLI 登入，不重裝桌面端。

依序記錄虛擬桌面、架構、瀏覽器網路、終端網路、安裝、本人登入、聊天、重開和可選程式任務。求助只附脫敏錯誤，不附密碼、驗證碼、登入連結、API Key 或訂閱網址。Agent 使用[執行檢查表](AGENT-RUNBOOK.md)。安裝和金鑰環步驟尚缺真實截圖，以上兩張來自實際操作；不保證長期帳號安全。
