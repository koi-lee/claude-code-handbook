# Connection problems with Claude on Mac? Build a separate environment from scratch

[简体中文](START-HERE.md) · [繁體中文](START-HERE.zh-TW.md) · [Test record](../README.en.md)

Encountered a region restriction or connection problem while using Claude in mainland China, and want to avoid repeatedly changing your everyday Mac setup?

This guide builds a separate Linux workspace for network settings, applications and sign-in state. The intended outcome is to check each access path, install and sign in to Desktop, then complete a first file task if you have Claude Code access.

I previously received an unsupported country or region message. Timeouts, region restrictions and account suspension require separate diagnosis. A VM does not change eligibility or guarantee account safety.

**Evidence (November 5, 2026):** A second, fresh UTM VM completed Debian ARM64 ISO installation, Xfce setup, separate networking, Desktop installation, owner email sign-in and real chat. Networking and sign-in survived a normal shutdown/start; application relaunch also retained sign-in. The test used 2GB RAM and a 20GiB virtual disk; the suggested 4GB/32GB provides more room. Networking used a standalone Mihomo service; the GUI proxy-client route was not retested. CLI sign-in and real project execution remain unverified.

## 0. Choose the outcome

Web chat needs no desktop installation. Desktop adds a separate application window; CLI works on projects. Installing one does not establish access to the others. Check current official account and region eligibility. Free chat does not imply CLI access; do not enable paid access automatically.

Check Apple menu → About This Mac for an Apple M-series chip. Reserve 4GB RAM, a 32GB virtual disk and extra host storage for downloads and growth. This route is not for Intel Macs or headless servers.

### Terms and reading routes

The **host** is your everyday Mac; the **guest** is Linux inside UTM, with its own terminal and files. **Desktop** is the windowed Claude app; **CLI** is the `claude` command used in a project. A **network profile** is your private provider configuration, not a Claude account or an automatic benefit of buying a VPS.

First installation: sections 1–6 for Desktop chat. Programming only: after network checks in section 5, go to section 7; Desktop is not a CLI prerequisite. Existing Linux desktop: start at section 4. Without a working authorized network service, resolve the prerequisite in section 5 before signing in repeatedly.

Copy code content, not the bash label. Read each block's result before continuing. The owner enters passwords locally.


### Check the prerequisites first

- **Working authorized connection and your own configuration:** continue through sections 1–6.
- **Only a VPS, without a deployed network service:** stop at section 5. Server deployment is outside this guide; a VPS purchase does not complete network setup.
- **Programming with Claude Code:** check access first. The verified endpoint here is Desktop chat; the CLI exercise remains unverified.


## 1. Download on the Mac

Install [UTM](https://mac.getutm.app/). From [Debian netinst](https://www.debian.org/distrib/netinst), choose an **arm64 netinst ISO**, not amd64 or a qcow2 cloud image. Compare its SHA-512 digest with the official checksum file; `shasum -a 512` followed by the ISO path computes the local digest. Stop on mismatch.

The [UTM Debian guide](https://docs.getutm.app/guides/debian/) includes older releases and Rosetta material. This route uses native ARM64, without Rosetta.

## 2. Create the VM in UTM

Choose + → Virtualize → Linux, attach the ISO, use the QEMU route rather than the optional Apple Virtualization backend, and allocate 4096MB RAM, 2 cores and 32GB storage. Name it `Claude Workspace`. Leave shared folders unset and keep the default NAT/shared-style network; do not add bridged networking or public port forwarding.

Start it. Expect a Debian installer menu. For a UEFI shell or black screen, stop and inspect the architecture, attached ISO and boot order rather than repeatedly creating VMs.

## 3. Install Debian

Follow the [Debian installer manual](https://www.debian.org/releases/stable/arm64/ch06s03.en.html). Choose readable language, actual location and keyboard layout. Set a hostname such as `claude-workspace`; a home setup can normally leave domain blank.

For Debian's ordinary-user sudo route, leave the root password blank and create your own regular user and password. If you set a root password, arrange sudo access before following user commands. Never run Claude as root.

**Disk confirmation:** guided use of the entire disk applies only to this new empty virtual disk, around 32GB. Stop if existing files or unfamiliar disks appear. This guide does not authorize erasing a physical disk or existing VM.

Choose a reachable Debian mirror; leave installer HTTP proxy blank unless you have a configured authorized proxy. In software selection retain Debian desktop environment, Xfce and standard system utilities. SSH server is unnecessary for this guide. Complete bootloader installation and reboot. If the installer returns, shut down, eject the ISO in UTM and restart instead of partitioning again.

Expected: a graphical Xfce login and desktop, not only a shell.

![UTM: Debian ARM64 ISO selected](../assets/03-utm-arm64-iso.png)

![Debian: proposed partitions on the new virtual disk](../assets/04-debian-partitions.png)

This test used a 20GiB empty virtual disk, shown as about 21.5GB by the installer. Check your own disk size before confirming writes; do not select a different disk to match this image.

### Installer choices used in this test

- Choose **Graphical install** at boot.
- Leave both root-password fields empty. The next full-name field may contain a nickname; create a lowercase username and remember it for Linux login. The next password belongs to that regular user.
- Disk sequence: **Guided — use entire disk → verify the new virtual disk size → all files in one partition → finish partitioning and write changes → Yes**. Only the final confirmation writes changes; recheck the target first. This example does not use LVM, encrypted LVM or manual partitioning.
- Answer **No** to scanning additional installation media. Use Space to toggle software selections; retain Xfce, Debian desktop environment and standard utilities, and deselect other desktops.


## 4. Check inside Linux

Open Applications → Terminal. Paste commonly uses Ctrl+Shift+V; Mac Command+V may not pass through.

```bash
cat /etc/os-release
uname -m
dpkg --print-architecture
whoami
```

Expect Debian, `aarch64`, `arm64`, and your regular username. Then:

```bash
sudo apt-get update
sudo apt-get install curl ca-certificates gnupg git python3 firefox-esr spice-vdagent
```

Sudo asks for the Linux user password; invisible typing is normal. Stop after errors. Keep package signatures enabled. See [UTM Linux support](https://docs.getutm.app/guest-support/linux/) for guest integration; log out and back in to check it.

## 5. Set up and verify guest networking

NAT provides connectivity, not a guaranteed separate exit. `127.0.0.1` inside Linux is Linux itself, not the Mac. Do not copy the Mac's loopback proxy address into the guest.

Try Debian's site and the official Claude page in Firefox. If both fail, inspect the VM network and DNS. If only Claude fails, inspect the authorized route and service availability. If the browser works but the terminal fails, test the terminal separately.

### Choose the path that matches what you have

| Available now | Next step | Completion evidence |
| --- | --- | --- |
| Working guest connection | Check Firefox and the terminal separately; do not reinstall networking | Both use the intended path |
| Your own Clash/Mihomo YAML or subscription | Import inside the guest and select a node | Profile loads without errors and the node connects |
| Only VPS login details | Follow the [self-hosted VPS guide](https://koi-lee.github.io/vps-selfhost-guide/), deploy your service and obtain your client profile, then return here | Deployed service plus usable connection configuration |
| None of the above | Establish eligibility and an authorized connection before Claude sign-in | Working connection, not merely a VPS purchase |

The linked guide covers general self-hosted networking, not an exact reproduction of this Evoxt setup or a guarantee of Claude access. Review domain, certificate, maintenance and cost requirements before buying anything.

### Import checklist

1. Obtain your own Clash/Mihomo-compatible configuration. A lone `vless://` or `ss://` URL is not a complete YAML profile; request a compatible profile rather than treating it as a subscription.
2. Save it inside the guest. If it is on the Mac, transfer only a dedicated temporary folder using UTM sharing; never share your entire home directory or publish the profile.
3. In Profiles, import YAML as a local file or a subscription URL as a remote profile. Paste credentials locally, confirm loading succeeds, then activate the profile. Labels vary by version.
4. Select the intended node under Proxies and check each application below. A latency probe does not establish successful Claude access.
5. On failure, inspect format or subscription errors. Do not disable certificate checks or send token-bearing URLs/full YAML to an Agent; preserve the previous profile.

A working authorized connection needs no VPS purchase. A **VPS is not a ready-to-use proxy**: you need a deployed service and your own private client configuration. This guide does not supply a server deployment script or the author's credentials.

Optional GUI route: download a Linux ARM64 `.deb` from the [Clash Verge Rev project's Releases](https://github.com/clash-verge-rev/clash-verge-rev/releases). Check the project identity. In the Linux terminal, type `sudo apt install ` followed by the actual downloaded file path. Do not use x64, dmg, or a wildcard that selects multiple packages. Launch from the application menu, import your own profile under Profiles, and choose the intended node under Proxies. Never submit private subscription links or YAML to public converters or Issues.

System proxy settings only cover applications that use them. If TUN is needed, follow the [project's service/TUN explanation](https://www.clashverge.dev/guide/term.html) inside the guest, preserve the original configuration and verify each application. On failure, turn off the newly enabled TUN and inspect logs; do not change the Mac proxy or blindly disable IPv6/firewalls. The original tested setup used a separate Mihomo service; this GUI route has not been reinstalled and tested on that guest.

For CLI only, when a guest-local HTTP listener is already running, set its actual port in the same terminal. Example for port 7890:

```bash
export HTTPS_PROXY=http://127.0.0.1:7890
export HTTP_PROXY=http://127.0.0.1:7890
export NO_PROXY=localhost,127.0.0.1
curl -I --connect-timeout 15 https://claude.ai
```

7890 is an example, not a required port. CLI supports HTTP/HTTPS proxies, not a direct SOCKS endpoint; see [official network documentation](https://code.claude.com/docs/en/network-config). These settings do not configure Desktop. Never use `curl -k`. A 403 is not proof of account suspension. `unset HTTPS_PROXY HTTP_PROXY NO_PROXY` removes these temporary variables. Browser and terminal exit checks are separate; third-party scores do not certify account safety.

## 6. Install and sign in to Desktop

Inside Linux:

```bash
git clone https://github.com/koi-lee/claude-code-handbook.git
cd claude-code-handbook
bash scripts/check-environment.sh
```

If using a downloaded ZIP, enter its extracted directory instead. Follow [INSTALL.md](INSTALL.md), one block at a time. Create a Linux keyring password if prompted, then enter your own Claude email and open the current sign-in email in the guest browser. Choose Open Link.

![Firefox callback: choose Open Link](../assets/01-open-link.png)

![Actual Desktop home after sign-in](../assets/02-desktop-home.png)

Check the account and plan. Send a harmless message and confirm a reply; the home screen alone proves only sign-in. Quit normally and reopen to test session retention. Reopening and cold startup still require your own acceptance checks.

![Desktop signed in on the fresh VM; see the evidence scope for chat and restart results.](../assets/05-desktop-signed-in.png)

### Which password is this?

| Prompt | What to enter |
| --- | --- |
| Linux login or sudo | Your Debian regular-user password, not the Mac password |
| Create a Linux keyring | A password you choose and save; it may match the Linux password. Keep encryption enabled |
| Unlock an existing keyring | Its original password, not a newly invented one |
| Claude email verification | Complete the current verification in your own mailbox; never give codes or login links to an Agent |

### Acceptance after sign-in

1. Ask an ordinary question, such as “Explain the difference between Git and GitHub”, and confirm a substantive reply. Do not send credentials, configuration or unnecessary environment details.
2. Quit and relaunch Claude; check sign-in retention.
3. Shut Linux down normally, wait for UTM to stop, eject any installer/configuration ISO, then start and log in again.
4. Without manually restarting the network service, check browser and terminal access separately, then open Claude. Record connectivity and sign-in separately; on failure inspect the service and keyring.


## 7. Optional: your first CLI task

Based on [official Quickstart](https://code.claude.com/docs/en/quickstart). Only CLI installation is verified in our setup. Check subscription or Console eligibility and costs before continuing; do not automatically buy a plan or enable extra usage.

```bash
curl -fsSL https://claude.ai/install.sh -o /tmp/claude-code-install.sh
less /tmp/claude-code-install.sh
```

Press q to exit. After reviewing and approving the official installer:

```bash
bash /tmp/claude-code-install.sh
```

Follow installer PATH instructions, reopen the terminal and run `claude --version`. If unavailable, try `~/.local/bin/claude --version` and inspect installation output. Do not use sudo. Native installation does not require manually installing Node; see [setup](https://code.claude.com/docs/en/setup).

```bash
mkdir -p ~/Projects/claude-first-task
cd ~/Projects/claude-first-task
ls -la
```

Stop if the directory contains unfamiliar files. Let the owner complete official authentication and review trust/permission prompts. Do not bypass permission checks or grant access to the entire Mac.

After confirming the directory is empty, launch the CLI and complete owner authentication as prompted:

```bash
claude
```

Ask: “Only create hello.py in this directory, using Python's standard library to print Hello, Claude. Do not install dependencies, use the network or read other directories. Explain the plan and wait for approval before writing.” Approve the plan, then inspect and run:

```bash
cat hello.py
python3 hello.py
```

Expect `Hello, Claude`. File content and successful execution, not a version string, establish task success. Stop on unexpected access, quota or billing prompts.

## 8. Daily use and recovery

Keep Mac login, Linux login, keyring and Claude credentials separate. Projects under `~/Projects` live inside Linux. Test sharing with a harmless file before exposing one project; do not share your home directory, SSH keys or password vault.

Shut down Linux normally and wait for UTM to stop. Minimizing does not free running memory. A historical guest reboot stalled in our setup, so forced power-off is not a routine step.

If boot returns to the installer, eject the ISO. For shell-only login, inspect desktop selection. For browser-only connectivity, inspect CLI proxy/TUN configuration. For a failed callback, check the handler and email expiry. If chat works but Code does not, check access and CLI sign-in rather than reinstalling Desktop.

Report stages separately: VM, architecture, browser network, CLI network, installation, sign-in, chat, reopening and project execution. Share only redacted errors. Real screenshots cover ISO selection, disk partitioning, email callback and signed-in home. Keyring and some installation screens remain missing; use the written instructions and expected results rather than treating absent images as evidence. Agents should use [AGENT-RUNBOOK.md](AGENT-RUNBOOK.md). No long-term account-safety guarantee is implied.
