#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Local, read-only checks. No network, credentials, account files, or public IPs.
set -eu
if [ "$(uname -s)" != Linux ]; then
  printf '%s\n' 'Run this inside the Linux guest, not on the Mac host.'
  exit 2
fi
printf '%s\n' '=== OS / architecture ==='
if [ -r /etc/os-release ]; then
  sed -n '/^PRETTY_NAME=/p' /etc/os-release
fi
uname -m
if command -v dpkg >/dev/null 2>&1; then dpkg --print-architecture; fi
printf '%s\n' '=== Desktop package ==='
if command -v dpkg-query >/dev/null 2>&1; then
  dpkg-query -W -f='${Package} ${Version} ${Architecture} ${Status}\n' claude-desktop 2>/dev/null || printf '%s\n' 'claude-desktop not registered'
fi
printf '%s\n' '=== KVM ==='
if [ -e /dev/kvm ]; then
  printf '%s\n' '/dev/kvm present; availability and permissions still require verification'
else
  printf '%s\n' '/dev/kvm absent; Cowork virtualization requirement is not met'
fi
printf '%s\n' '=== Memory / disk ==='
if command -v free >/dev/null 2>&1; then free -h; fi
df -h /
printf '%s\n' 'Local checks only. Sign-in, real requests, eligibility and long-term reliability are not tested.'
