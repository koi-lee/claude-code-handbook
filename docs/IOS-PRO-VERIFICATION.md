# iPhone 开通 Claude Pro，完成验证并在 UTM 确认权益

2026 年 11 月 28 日个人实测。Apple 显示购买成功后，Claude 仍要求身份验证。用本人中国护照和自拍完成 Persona 流程后，iPhone 的 Billing 显示 **Pro plan**，同一 Claude 账号在 UTM 的 Claude Desktop 刷新后也显示 **Pro**。

这记录了一次成功开通。Claude 的服务地区要求与证件签发国是两个问题，账号是否符合使用条件以官方规则和实际提示为准。[Anthropic 支持地区](https://www.anthropic.com/legal/supported-regions) · [Claude 身份验证说明](https://support.claude.com/en/articles/14328960-identity-verification-on-claude)

## 1. 在 iPhone 购买 Pro

1. 从 App Store 找到开发者为 **Anthropic PBC** 的 **Claude by Anthropic**。
2. 登录准备在 UTM 使用的同一个 Claude 账号。在 Claude 内选择 **Get Pro plan**，核对 Apple 确认页上的套餐、价格和续订条款。这次显示 **US$20.00/月**。
3. 如果 Apple 显示 **Insufficient Remaining Store Credit**，先检查付款 Apple 账号的可用余额及结账所需金额。以 Apple 页面提示为准。本次首次遇到此提示，随后购买成功。看到 **Your purchase was successful** 后，可回 Claude 查看权益状态。

![Apple 内购成功提示](../assets/ios-pro-verification/apple-purchase.png)

[Claude 官方 iOS 订阅说明](https://support.claude.com/en/articles/9266495-how-do-i-sign-up-for-claude-pro-on-the-claude-app-for-ios)

## 2. 遇到 Verification pending 时完成验证

1. 从 Claude App 点 **Continue to verify**，进入 Persona。证件国家按实际签发国填写。本次使用本人中国护照。
2. 按页面拍摄护照资料页，然后完成真人自拍。首次自拍未通过时，页面提示摘下眼镜、把脸放在取景框中央，再按提示向左右转脸。这次重试后看到 Persona 的完成页。
3. 点 **Done**。回到 Claude 网页看到 **Verification submitted**，再回 App 的 **Settings → Billing** 确认是否显示 **Pro plan**。提交页确认材料已送出，实际权益以 App 里的套餐状态为准。

![Claude 显示验证已提交](../assets/ios-pro-verification/verification-submitted.png)

![Claude Billing 显示 Pro plan](../assets/ios-pro-verification/claude-pro-billing.png)

## 3. 在 UTM 核对同一账号的权益

已有虚拟机可回到其中的 Claude Desktop，确认账号一致后刷新并查看账号菜单。此次显示 **Pro**。需要从零搭建时见 [UTM 与 Claude Desktop 入门](START-HERE.md)。

本次核对到 Desktop 的 Pro 标识。Claude Code 的真实项目会话仍待单独验证。订阅若一直无法激活，可保留 Apple 订单凭证并联系 Claude 支持。通过 Apple 购买的订单如需申请退款，可到 [Apple 报告问题](https://reportaproblem.apple.com/) 查看是否符合条件。

截图仅保留状态区域。公开分享时请遮住邮箱、验证码、验证二维码、订单号和证件信息。
