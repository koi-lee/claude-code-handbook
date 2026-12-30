# Claude Code Handbook

[简体中文](README.md) · [English](README.en.md) · [繁體中文](README.zh-TW.md)

## Latest guide · compiled December 30, 2026

[**Using Claude Code on a Mac (Simplified Chinese)**](docs/MAC-CLAUDE-CODE.md) covers native Mac and UTM routes, installation, authentication and a first response. [Public network verification record (Simplified Chinese)](docs/NETWORK-VERIFICATION.md). [Download PDF](docs/MAC-CLAUDE-CODE.pdf).

Mac CLI sign-in and a first response were verified on December 3; a minimal UTM request after restarting the proxy client was verified on December 21. December 27 routing checks are recorded separately for Mac, OPPO and iPhone; the UTM routing update remains deferred. Real project file tasks and long-term reliability remain unverified. The November Desktop article below is a historical record, not the latest CLI status.

[**Start from zero**](docs/START-HERE.en.md) · [Read online](https://docs.siheai.uk/en/) · [Installation commands](docs/INSTALL.md) · [Read-only environment check](scripts/check-environment.sh)

A practical record of setting up Claude tools, starting with a separate Linux workspace on an Apple Silicon Mac. For readers who want reproducible steps, troubleshooting, and a clear distinction between the different tools.

**Current verified scope**: the first guide covers Claude Desktop installation, email sign-in, and chat in UTM with Debian ARM64. Claude Code CLI is installed, but real project tasks remain unverified. The repository name does not imply that every workflow has been tested.

## First tested setup: Claude Desktop in Mac UTM

**Apple Silicon Mac · UTM · Debian ARM64 · official Claude Desktop Linux beta**

By [Koi Lee / Koi的AI转型手记](https://github.com/koi-lee)
Test record: November 4, 2026; fresh VM rerun: November 5, 2026

I use my Mac for everyday work and development. When using Claude in mainland China, I encountered a message saying that my country or region was not supported. I then started managing Claude in a separate environment, reducing overlap with existing Mac proxy settings, browser sessions and development configuration.

I created a Linux workspace in UTM, started with web chat, and then installed official Claude Desktop. Email sign-in and actual chat worked in the current environment. This guide covers setup, network checks, installation and sign-in, and includes a first Claude Code exercise.

**Isolation reduces configuration mixing; it does not change service eligibility or guarantee continued access. Claude Code CLI is installed, but its sign-in and real project execution remain unverified here.**

## Before you start

**New to this setup? Read [Start from zero](docs/START-HERE.en.md)** for UTM, Debian, guest networking, Desktop and an optional CLI exercise. This page retains the tested Desktop record; new documentation-based steps are marked separately.

1. Check architecture inside Linux: expect `arm64`, not a Mac terminal.
2. Check the official Claude page in the same guest browser. Reachability and account eligibility are separate checks; fix network access first if needed.
3. Follow [installation commands](docs/INSTALL.md), then launch as a regular Linux user.
4. Set the keyring password yourself, verify your email, and choose **Open Link**.
5. Send a message and receive a reply, then test quitting and reopening.

For CLI programming, continue to [Start from zero, section 7](docs/START-HERE.en.md) for plan checks, sign-in and the acceptance exercise; that route remains unverified here. Agents should first read the [execution checklist](docs/AGENT-RUNBOOK.md).

## What you get

- A clear distinction between web chat, Desktop, Claude Code CLI, and Cowork.
- An official installation path for an existing ARM64 Linux desktop.
- Explanations of keyring passwords and the email login callback.
- A checklist that separates “installed” from “usable for a project”.
- A local, read-only diagnostic script that does not collect credentials.


## Tested state

| Item | Evidence and status |
| --- | --- |
| Guest | Debian 13 ARM64; 2 vCPU; about 4GB RAM; 32GB disk |
| Desktop package | 4.16336.0 / arm64; package installation verified |
| Keyring | Password created by the user; sign-in page opened |
| Authentication | Email link opened in Firefox and handed back to Desktop |
| Real chat | User-supplied screenshot shows an actual reply and synced history |
| Plan | Free in the screenshot; no paid upgrade completed |
| Claude Code CLI | 2.1.308 installed; CLI login and real project execution not verified in this run |
| Cowork | /dev/kvm absent; virtualization requirements not met |
| Session persistence | Retained after quitting/relaunching and after a normal shutdown/start on the fresh VM |
| Fresh VM rerun | Debian 13.7.0 ARM64, Xfce, 2GB RAM, 20GiB virtual disk; Desktop installation, sign-in and real chat passed |
| Network after restart | Service started automatically; IPv4 HTTPS used the existing Evoxt Malaysia exit. Full IPv6 leak testing remains unverified |
| Long-term reliability | Not yet verified |

Versions describe this test, not a promise about the latest release. This record does not establish successful Code or Cowork operation.

## 1. Choose the right product

Web chat, the Desktop application, the terminal-based Claude Code CLI, and Cowork are different entry points. Desktop can also expose Code features, but installing it does not unlock paid features.

Check the [official availability and plan table](https://support.claude.com/en/articles/10065433-install-claude-desktop). The Free account in this test demonstrated chat only.

## 2. Prepare a Linux desktop

Skip VM creation if you already have a working guest. Otherwise:

1. Install UTM from its [official site](https://mac.getutm.app/) and obtain official Debian ARM64 installation media.
2. Use an ARM64 Linux guest on Apple Silicon. This test used UTM's QEMU backend, without x86 emulation or Rosetta.
3. The test allocation was 2 cores, 4GB RAM, and 32GB disk. It is a reference configuration, not a recommendation for large builds.
4. Install a desktop environment and check the guest:

```bash
cat /etc/os-release
uname -m
dpkg --print-architecture
df -h /
```

Debian's package architecture should be arm64; uname normally reports aarch64. See [UTM's Linux guest documentation](https://docs.getutm.app/guest-support/linux/) for guest tools. Minimize shared folders and expose only the test files you need. Minimizing UTM does not release the guest's resources.

## 3. Diagnose connectivity separately from account eligibility

This guest had its own network configuration. Plain HTTPS and explicit-proxy probes returned the same exit during testing; browser diagnostics provided additional observations. These were point-in-time checks of particular paths.

```mermaid
flowchart LR
    A[Mac: daily workspace] --> B[UTM: Linux guest]
    B --> C[Guest network configuration]
    C --> D[Official Claude services]
    B --> E[Guest project files]
```

The guest still depends on the host and upstream network. A TUN switch alone does not prove DNS, UDP, IPv6, and failure recovery all follow the intended route.

[Net.Coffee](https://ip.net.coffee/claude/) may help with diagnostics. It is not an official Anthropic account-safety check. A score, hosting-IP classification, or “proxy not detected” label cannot establish account safety. A DNS resolver's address need not equal the web exit address. Browser results do not validate CLI traffic.

This repository does not provide region spoofing, account-ban workarounds, CAPTCHA bypasses, or proxy-purchasing instructions. Use services only when eligible. Date caveat: on the research date, the [Supported Regions page](https://www.anthropic.com/legal/supported-regions) displayed an effective date of November 12, 2026, after this test. The [October 8 announcement](https://www.anthropic.com/news/2026-usage-policy-update) explains the schedule. Do not mislabel a future-dated version as already effective on November 4.

### VPS used in this test

The guest uses **Evoxt Kuala Lumpur, VM-0.5, 500GB/month**. RackNerd serves my separate Mac setup. Sign-in and chat worked, but speed was disappointing and the allowance was small for my needs; this is not a blanket purchase recommendation. A new IP or route needs its own testing.

[Evoxt referral link](https://console.evoxt.com/aff.php?aff=5503)

## 4. Install the official ARM64 app

Use the shared [INSTALL.md](docs/INSTALL.md) command sequence. Keeping commands in one file prevents translation drift.

The sequence checks architecture, verifies the signing key, adds the official apt repository, previews dependencies, installs the app and keyring, and launches as a regular user.

The first dependency preview failed in this test. Refreshing Debian's package indexes resolved it. Do not mix distribution repositories or disable signature verification to force an installation.

Because this guest lacks KVM, the optional nested-virtualization components were not installed. This is not a complete Cowork environment.

## 5. Understand the keyring prompt

“Choose password for new keyring” asks you to create a Linux keyring password to protect saved credentials. It is not a request for your Claude account password. You may choose whether it matches your Linux login password. Do not leave it blank to bypass encryption.

Save the password you actually set in your password manager, for example as `UTM · Claude Linux · Default Keyring`, with your Linux username. Do not save a different auto-generated password by mistake.

## 6. Complete email sign-in

1. Enter the existing account email in Desktop and choose Continue with email.
2. Open your mailbox in the guest browser and open the new login message yourself.
3. Firefox may ask to open a claude link with Claude.
4. Confirm the handler is the official app, then choose **Open Link**. Permanent permission is optional.
5. Check the account, plan, and history in Desktop. Send a harmless test message and confirm an actual reply.

If a link expires, request a new one in Desktop rather than repeatedly opening old messages. Authentication belongs to the account owner; do not import session cookies from another browser.

![Actual screenshot: Firefox asks to open Claude. Choose Open Link.](assets/01-open-link.png)

Actual screenshot: Firefox asks to open Claude. Choose Open Link.

![Actual screenshot: Desktop home after sign-in. Send a message to verify chat separately.](assets/02-desktop-home.png)

Actual screenshot: Desktop home after sign-in. Send a message to verify chat separately.

## 7. Two issues encountered

**Blank window after creating the keyring.** A normal application restart restored the welcome page and sign-in flow in this case. The root cause remains undetermined. Do not start by deleting app data, reinstalling, or disabling the sandbox.

**Dropped characters in UTM input.** Automated typing omitted part of the email address. Slower input worked. Verify the entire address before submitting it.

In this Linux desktop, the top taskbar and Alt + Tab switch guest apps. macOS Command + Tab switches host apps.

## 8. Verify the result

- [ ] Desktop opens with the intended account.
- [ ] A simple message receives a real response.
- [ ] Normal quit and relaunch preserve sign-in.
- [ ] Guest shutdown and startup restore networking and the client.
- [ ] For Code, verify plan eligibility and complete a real file-edit-and-run task in an empty test directory.
- [ ] Identify guest-only files and intentionally shared host folders.
- [ ] Label untested items explicitly.

Run the [local environment checker](scripts/check-environment.sh) inside Linux:

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

It inspects OS, architecture, package state, KVM, memory, and disk. It makes no network requests, reads no account or keyring data, prints no public IP, and changes no settings. Its result is not an eligibility verdict.

## Inspiration and what I did differently

Inspired by TechShrimp's [video tutorial](https://www.youtube.com/watch?v=8lNWd7PvvCU). The video uses Windows Hyper-V; my contribution is the Mac/UTM ARM64 installation and the documented keyring and callback experience.

| Video direction | Treatment here |
| --- | --- |
| Separate workspace | Retained as environment management, not an anti-ban mechanism |
| Check exit, DNS, and UDP separately | Retained with explicit test boundaries |
| Windows network-adapter settings | Not copied blindly to Linux |
| Green scores and timezone/language matching | Not treated as eligibility or safety proof; no location spoofing requirement |
| Account aging, spare accounts, usage margins | Not adopted without causal evidence |

This is an original case study, not a translated transcript. The video, its screenshots, and third-party binaries are not redistributed.

## Share reproducible evidence

When reporting a problem, include OS, architecture, failing step, and a redacted error. Never include email addresses, tokens, cookies, node URLs, keys, or a complete VM image.

If this saved you debugging time, Star it. For my AI coding and product experiments, [follow Koi Lee](https://github.com/koi-lee).

Documentation: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Original scripts: [MIT](LICENSE). Preserve attribution and indicate changes when reusing the article. Third-party works are excluded; see [NOTICE](NOTICE.md).


![Signed-in home on the fresh VM. This image proves sign-in only; chat and restart results are recorded in the table above.](assets/05-desktop-signed-in.png)
