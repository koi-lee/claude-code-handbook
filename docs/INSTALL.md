# Official ARM64 installation / 官方 ARM64 安装 / 官方 ARM64 安裝

Checked / 核对 / 核對：2026-11-04。Run inside the Debian guest, not macOS. 在 Debian 来宾内运行，非 Mac 终端。請在 Debian 來賓內執行，而非 Mac 終端。

This procedure was used on Debian 13 ARM64. Review every command. Sudo changes guest system packages. 本次环境为 Debian 13 ARM64；逐项检查命令，sudo 会修改来宾系统。此次環境為 Debian 13 ARM64；請逐項檢查指令，sudo 會修改來賓系統。

Source / 来源 / 來源：[Anthropic Linux installation](https://code.claude.com/docs/en/desktop-linux)。Follow current vendor documentation if it changes. 官方流程更新后应重新核对。官方流程更新後應重新核對。

Read [Agent execution checklist](AGENT-RUNBOOK.md) for prerequisites and stop conditions. 每段执行后检查结果；失败后不要继续下一段。If a command fails, stop before the next block.

## 1. Check architecture / 检查架构 / 檢查架構

```bash
dpkg --print-architecture
```

Expected: `arm64`. Stop for any other result. 其他结果先停止。其他結果請先停止。

## 2. Tools and signing key / 工具与签名 / 工具與簽章

```bash
sudo apt-get update
sudo apt-get install curl gnupg ca-certificates
curl -fsSLo /tmp/claude-desktop-key.asc \
  https://downloads.claude.ai/claude-desktop/key.asc
gpg --show-keys --with-fingerprint /tmp/claude-desktop-key.asc
```

Compare the full fingerprint before continuing / 继续前核对完整指纹 / 繼續前核對完整指紋：

```text
31DD DE24 DDFA B679 F42D 7BD2 BAA9 29FF 1A7E CACE
```

If different, stop and verify the current official instructions. 如不一致，停止并核对当前官方信息。如不一致，請停止並核對目前官方資訊。

## 3. Official apt repository / 官方软件源 / 官方套件來源

If these paths already contain custom configuration, inspect and back them up first. 已有自定义文件时先检查备份，不直接覆盖。已有自訂檔案時請先檢查及備份，勿直接覆寫。

```bash
sudo install -m 644 /tmp/claude-desktop-key.asc \
  /usr/share/keyrings/claude-desktop-archive-keyring.asc
printf '%s\n' \
  'deb [arch=arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main' \
  | sudo tee /etc/apt/sources.list.d/claude-desktop.list
sudo apt-get update
```

## 4. Review, then install / 预览后安装 / 預覽後安裝

This variant omits optional Cowork virtualization packages and explicitly includes a keyring for a minimal desktop. 本方案跳过 Cowork 可选虚拟化组件，明确安装密钥环。本方案略過 Cowork 選用虛擬化元件，並明確安裝金鑰環。It is not a complete Cowork setup.

```bash
sudo apt-get -s install --no-install-recommends claude-desktop gnome-keyring
```

Review the proposed changes before continuing. 先阅读模拟结果；若将删除已有软件或存在依赖错误，停止。請先閱讀模擬結果，有移除套件或相依錯誤時停止。

```bash
sudo apt-get install --no-install-recommends claude-desktop gnome-keyring
```

The package manager selects the available version. This run installed `4.16336.0`; do not pin this old version without a reason. 版本由软件源决定，不将本次版本当作永久最新版。版本由套件來源決定，勿將此次版本當成永久最新版。

## 5. Verify and launch / 验证与启动 / 驗證與啟動

```bash
dpkg-query -W -f='${Package} ${Version} ${Architecture} ${Status}\n' claude-desktop
claude-desktop
```

Launch as your regular desktop user. Do not use sudo or disable the sandbox. 使用普通桌面用户启动，不用 sudo、不关闭沙箱。請以一般桌面使用者啟動，勿用 sudo，也勿停用沙箱。

Create or unlock the keyring yourself, then complete official sign-in. 本人设置或解锁密钥环后完成登录。請本人設定或解鎖金鑰環，再完成登入。

## Updates / 更新

Linux updates are delivered through apt. Inspect the specific package update first / 先检查客户端更新 / 請先檢查用戶端更新：

```bash
apt-cache policy claude-desktop
sudo apt-get install --only-upgrade claude-desktop
```

Do not perform an unrelated full-system upgrade merely to follow this article. 不为本文顺带升级整个系统。勿為本文順便升級整個系統。

## Troubleshooting / 排错 / 疑難排解

- Missing dependencies: refresh all configured Debian indexes and check exact errors; do not disable package signatures. 依赖缺失先更新索引并读错误。相依套件缺失時先更新索引並閱讀錯誤。
- Unsaved login: check whether the keyring is unlocked; keep encryption enabled. 登录无法保存先查密钥环是否解锁。登入無法儲存時先檢查金鑰環是否解鎖。
- No `/dev/kvm`: do not claim Cowork is available. 没有 KVM 不应声称 Cowork 可用。沒有 KVM 時不應宣稱 Cowork 可用。
- Blank window: this test recovered after a normal restart; cause undetermined. 本次白屏正常重启应用后恢复，根因未定。此次白畫面正常重新啟動應用程式後恢復，根因未定。
