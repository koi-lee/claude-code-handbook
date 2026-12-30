# Claude Code Handbook · Claude Code 實踐手冊

[简体中文](README.md) · [English](README.en.md) · [繁體中文](README.zh-TW.md)

## 最新教學 · 2026-12-30 整理

[**新手如何在 Mac 使用 Claude Code（簡體中文）**](docs/MAC-CLAUDE-CODE.md)：Mac 與 UTM 路線、安裝授權、首次回覆與複驗。[公開網路複驗記錄（簡體中文）](docs/NETWORK-VERIFICATION.md)。 [下載 PDF](docs/MAC-CLAUDE-CODE.pdf)。

12 月 3 日已在 Mac 完成 CLI 授權與首次回覆；12 月 21 日已在 UTM 複驗代理客戶端重啟後的最小請求。12 月 27 日的 Mac、OPPO、iPhone 分流結果分別記錄，UTM 分流更新暫緩。實際專案檔案任務與長期穩定性仍未驗收。下方保留 11 月 Desktop 歷史文章，不代表最新 CLI 狀態。

[**從零開始：完整安裝路線**](docs/START-HERE.zh-TW.md) · [線上閱讀](https://docs.siheai.uk/zh-tw/) · [安裝指令](docs/INSTALL.md) · [唯讀環境檢查](scripts/check-environment.sh)

從 Mac 上的獨立 Linux 工作臺開始，記錄 Claude 工具的安裝、設定與使用證據。提供給希望分清工具入口、重現步驟並排查問題的讀者。

**目前實測範圍**：本儲存庫首篇記錄涵蓋 Claude Desktop 在 UTM Debian ARM64 中的安裝、電子信箱登入與聊天。Claude Code CLI 已安裝，但實際專案任務尚未驗證；儲存庫名稱不代表這些能力已全部驗收。

## 首篇實測：Mac UTM 中安裝 Claude Desktop

**Apple Silicon Mac · UTM · Debian ARM64 · 官方 Claude Desktop Linux 測試版**

作者：[Koi的AI转型手记 / Koi Lee](https://github.com/koi-lee)
實測記錄日期：2026-11-04；全新虛擬機器重跑：2026-11-05

我的日常工作和開發都在 Mac 上。在大陸使用 Claude 時，我曾遇到「所在國家或地區不受支援」的提示。因此，我開始單獨管理 Claude 的使用環境，避免與 Mac 既有的網路代理、瀏覽器狀態和開發設定混在一起。

我在 UTM 中建立獨立 Linux 工作臺，先用網頁版，再安裝官方 Claude Desktop；目前環境已完成電子信箱登入與實際聊天。本教學記錄環境準備、網路檢查、安裝和登入，並提供 Claude Code 的首個程式任務練習。

**環境隔離用於減少設定混用，不能改變服務的地區及帳號要求，也不保證長期可用。Claude Code CLI 已安裝，登入與實際專案任務仍待驗證。**

## 開始前：你需要準備什麼

**首次安裝請先讀[從零開始](docs/START-HERE.zh-TW.md)**：涵蓋 UTM、Debian 桌面、來賓網路、Desktop 與可選 CLI 練習。下文保留已完成的 Desktop 實測，新增路線及未驗證部分另行標註。

1. 在 Linux 內檢查架構，預期為 `arm64`，勿在 Mac 終端執行。
2. 在同一虛擬機器的瀏覽器確認能開啟官方 Claude 頁面。網路可達與帳號資格須分開檢查；網路不通先處理網路。
3. 按[安裝指令](docs/INSTALL.md)安裝，以一般 Linux 使用者啟動。
4. 本人設定金鑰環、完成郵件驗證，點選 **Open Link** 返回應用程式。
5. 傳送訊息收到回覆，再檢查退出重開是否保留登入。

要用 CLI 寫程式？前往[從零開始第 7 節](docs/START-HERE.zh-TW.md)完成登入及檔案練習；此部分尚未實測。交給 Agent 時，先讀[執行檢查表](docs/AGENT-RUNBOOK.md)。

## 這份開源記錄能幫你什麼

- 區分 Claude 網頁、桌面端、Claude Code 命令列和 Cowork，避免裝錯工具。
- 在已有 UTM Linux 桌面上安裝正確架構的官方用戶端。
- 理解金鑰環密碼、電子信箱驗證和“Open Link”回跳。
- 用一張驗收清單區分安裝成功、能聊天和能做專案。
- 用唯讀指令碼檢查本地環境，不收集帳號、Cookie 或節點金鑰。


## 先看實際完成到了哪裡

| 專案 | 結果與依據 |
| --- | --- |
| Linux 桌面 | Debian 13 ARM64，2 vCPU、約4GB記憶體、32GB磁碟 |
| 官方桌面用戶端 | 4.16336.0 / arm64，套件安裝狀態正常 |
| 金鑰環 | 使用者本人設定密碼後，用戶端進入登入頁 |
| 電子信箱登入 | 郵件驗證後從 Firefox 回跳桌面用戶端 |
| 實際聊天 | 使用者提供的用戶端截圖顯示已收到回覆、歷史會話已同步 |
| 帳號套餐 | 截圖為 Free；沒有完成付費升級 |
| Claude Code CLI | 2.1.308 已安裝；本輪未完成 CLI 登入及真實專案任務 |
| Cowork | 來賓沒有 /dev/kvm，不滿足所需虛擬化條件 |
| 重開後保留登入 | 新驗證機退出重開及正常關機再開機後，均保留登入 |
| 全新虛擬機器重跑 | Debian 13.7.0 ARM64、Xfce、2GB 記憶體、20GiB 虛擬磁碟；Desktop 安裝、登入與實際聊天通過 |
| 重啟後網路 | 代理服務自動執行，IPv4 HTTPS 仍經原 Evoxt 馬來西亞出口；完整 IPv6 洩漏檢查尚未驗證 |
| 多天、多種網路下穩定性 | 待驗證 |

版本僅記錄這次測試，不表示讀者安裝時仍是最新版。本文沒有聲稱驗證了 Claude Code 程式設計、Cowork 或長期帳號安全。

## 1. 先分清四種入口

**網頁版**適合聊天、上傳材料；**Claude Desktop**是獨立桌面應用；**Claude Code CLI**在終端中處理專案；**Cowork**是桌面端的另一種任務工作方式，有額外環境要求。桌面端也能提供 Code 入口，但安裝用戶端不會自動開通付費能力。

套餐與平臺能力會變化，安裝前核對[官方安裝和功能表](https://support.claude.com/en/articles/10065433-install-claude-desktop)。我們當前免費帳號驗證的是聊天。

## 2. 準備獨立 Linux 桌面

已有可用 UTM 虛擬機器，可以直接往下走。新建環境時：

1. 從 [UTM 官網](https://mac.getutm.app/)安裝應用，使用 Debian 官方 ARM64 安裝介質。
2. 在 Apple Silicon 上選擇 ARM64 Linux 虛擬化；本次使用 UTM QEMU 後端，未使用 x86 模擬或 Rosetta。
3. 參考本次配置分配2核、4GB記憶體、32GB磁碟，安裝帶桌面的 Debian。它是測試配置，不是大型專案的效能推薦。
4. 正常啟動 Linux，在終端執行下方命令；Debian 中 dpkg 的架構名稱應為 arm64，uname 通常顯示 aarch64。

```bash
cat /etc/os-release
uname -m
dpkg --print-architecture
df -h /
```

[UTM Linux 文件](https://docs.getutm.app/guest-support/linux/)提供來賓工具說明。虛擬機器仍佔用 Mac 的記憶體和磁碟，最小化視窗不等於關機。檔案共享預設保持最少，只給測試專案開放需要的目錄。

## 3. 先檢查網路，再判斷帳號

這次虛擬機器配置了獨立網路服務。普通 HTTPS 與顯式代理檢查曾返回相同出口；瀏覽器檢測也有對應截圖。這些結果只覆蓋當時測試的路徑。

```mermaid
flowchart LR
    A[Mac: daily workspace] --> B[UTM: Linux guest]
    B --> C[Guest network configuration]
    C --> D[Official Claude services]
    B --> E[Guest project files]
```

虛擬機器有自己的配置，但基礎連線仍依賴 Mac 和上游網路。不要因為開啟 TUN，就斷言所有協議、IPv6、DNS 和故障恢復都按預期執行。

可以用 [Net.Coffee](https://ip.net.coffee/claude/)輔助觀察，但它不是 Anthropic 官方安全認證。機房 IP、檢測分數或“未檢測到代理”不能推出帳號安全。DNS 解析器的 IP 與網頁出口不同，也不自動錶示洩漏；需要結合解析路徑判斷。瀏覽器檢查不等於 CLI 檢查。

本倉庫不提供節點購買、地區偽裝、驗證碼繞過或封禁規避操作。應在符合服務條件的情況下使用。另需注意：核對當天，[地區政策頁面](https://www.anthropic.com/legal/supported-regions)標註生效日為2026-11-12，晚於本次實測日期；[10月8日公告](https://www.anthropic.com/news/2026-usage-policy-update)說明了更新安排，不能把未來版本誤標為當天已經生效。

### 本次使用的 VPS

虛擬機器使用 **Evoxt 吉隆坡 VPS，VM-0.5，每月 500GB 流量**。Mac 日常環境的 RackNerd 是另一台伺服器。本次能登入及聊天，但速度不理想，流量也不夠我的日常需求，不據此建議所有讀者購買；新 IP 與線路須另測。

[Evoxt 推廣連結](https://console.evoxt.com/aff.php?aff=5503)

## 4. 安裝官方 ARM64 用戶端

完整命令放在 [INSTALL.md](docs/INSTALL.md)，三種語言共用一個命令來源，避免翻譯後命令不一致。

流程是：核對系統 → 下載並核驗官方簽名 → 新增官方 apt 源 → 模擬安裝檢視依賴 → 安裝用戶端和金鑰環 → 普通使用者啟動。

本次第一次模擬安裝提示依賴不可用，更新 Debian 套件索引後恢復。不要為解決依賴問題混裝其他發行版的軟體源，也不要關閉簽名驗證。

由於當前來賓沒有 KVM，我們未安裝 Cowork 推薦的巢狀虛擬化元件。該選擇不構成完整 Cowork 環境。

## 5. 第一次啟動：密碼到底是哪一個

執行應用後可能出現 **Choose password for new keyring**。

這是給 Linux 金鑰環新設定密碼，用於保護儲存的登入憑據。它不是 Claude 帳號密碼；是否與 Linux 登入密碼相同，由本人選擇。不要設空密碼來跳過加密。

將實際設定的密碼存入密碼管理器，標題可填 `UTM · Claude Linux · Default Keyring`，使用者名稱填 Linux 使用者。勿誤存管理器自動產生的另一組密碼。

## 6. 電子信箱驗證後，回到桌面端

1. 在用戶端填已有帳號電子信箱，選擇 Continue with email。
2. 在虛擬機器瀏覽器裡登入自己的電子信箱，開啟本次登入郵件。
3. 點選郵件連結後，Firefox 可能詢問是否允許 claude.ai 用 Claude 開啟連結。
4. 確認目標是剛安裝的官方應用，點選 **Open Link**。不必勾選永久允許。
5. 回到桌面應用，檢查帳號名稱、套餐和歷史會話，再發一條不含隱私的測試訊息。

登入連結可能過期。失效時回到用戶端重新請求一次，不連續反覆點選舊郵件。身份驗證由帳號本人完成，不匯入其他瀏覽器的 Cookie。

![實際截圖：Firefox 詢問是否開啟 Claude，點選右下角 Open Link。](assets/01-open-link.png)

實際截圖：Firefox 詢問是否開啟 Claude，點選右下角 Open Link。

![實際截圖：返回 Desktop 首頁。首頁表示已登入；仍須傳送訊息驗證聊天。](assets/02-desktop-home.png)

實際截圖：返回 Desktop 首頁。首頁表示已登入；仍須傳送訊息驗證聊天。

## 7. 我遇到的兩個問題

**設定金鑰環後出現白屏。** 本次正常結束並重新開啟用戶端後，出現歡迎頁並能進入登入頁。這是一次恢復結果，尚未確定白屏根因，不建議一開始刪配置、重灌或關閉應用沙箱。

**UTM 輸入偶爾丟字。** 本次自動化輸入完整電子信箱時發生缺字，降低輸入速度後正確。提交前逐字核對電子信箱，比連續重試登入更重要。

Linux 桌面頂部工作列可切換 Firefox 與 Claude；Alt + Tab 切換來賓應用。Mac 的 Command + Tab 切換的是宿主應用，二者別混用。

## 8. 安裝完成後，用這張清單驗收

- [ ] 桌面用戶端可以啟動，顯示正確帳號。
- [ ] 發出簡單訊息並收到實際回覆。
- [ ] 正常退出、重開，確認登入是否保留。
- [ ] 正常關機再啟動虛擬機器，複查網路與用戶端。
- [ ] 如果要用 Code，先確認套餐，再在空白測試目錄完成一次真實檔案修改和執行。
- [ ] 檢查哪些檔案只在來賓中，哪些共享給 Mac。
- [ ] 明確本次沒驗證的專案，不把待驗證寫成通過。

可在 Linux 內執行本倉庫的 [唯讀環境診斷指令碼](scripts/check-environment.sh)：

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

指令碼只檢查系統、架構、套件、KVM、可用記憶體與磁碟。不聯網、不讀取金鑰環或帳號，不輸出真實公網 IP，不會替你登入或修改設定。執行通過也不表示帳號具備使用資格。

## 參考影片：借鑑的是方法，不是安全保證

參考：技術爬爬蝦 TechShrimp 的[《如何長期穩定使用Claude訂閱，原理+實操的手把手教學》](https://www.youtube.com/watch?v=8lNWd7PvvCU)。作者以 Windows Hyper-V 演示，我的增量是 Mac UTM、ARM64 官方桌面安裝、金鑰環及登入回跳的實際記錄。

| 影片中的方向 | 本文的處理 |
| --- | --- |
| 用獨立環境減少混雜 | 保留為環境管理方法，不解釋為防封機制 |
| 分別觀察出口、DNS、UDP | 保留排查思路，說明測試覆蓋範圍 |
| Windows 網絡卡操作 | 不照搬到 Linux，避免誤斷虛擬機器上游連線 |
| 檢測全綠、時區/語言對齊 | 不作為官方資格或安全保證，不要求偽造所在地 |
| 養號、額度留餘量、備用帳號 | 沒有因果證據，不作為教程步驟 |

本文不是影片字幕翻譯，也沒有重新分發影片、作者截圖或第三方套件。影片作者的觀點與本次實測結論分別標註。

## 留下可複用的證據

復現時歡迎提供系統版本、架構、失敗步驟和**脫敏後的錯誤資訊**。請勿提交電子信箱、驗證碼、Cookie、節點連結、金鑰或整機映象。

如果這份記錄節省了你的排查時間，歡迎 Star；想看我繼續記錄 AI 程式設計和產品實踐，歡迎[關注 Koi Lee](https://github.com/koi-lee)。

文件使用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)，原創指令碼使用 [MIT](LICENSE)。轉載需保留作者、來源連結並標註修改；第三方作品不納入本倉庫授權。詳見 [NOTICE](NOTICE.md)。


![新驗證機登入後的首頁。此圖只證明登入；實際聊天及重啟結果見上方驗收表。](assets/05-desktop-signed-in.png)
