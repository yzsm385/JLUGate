🌐 [中文](Privacy) · [English](Privacy.en)

# 🔒 Privacy & Security

## What is in the repo

- Only code, sanitized fixtures and public docs
- `Fixtures/` uses synthetic accounts, reserved documentation addresses and recomputed digests
- Raw captures, real credentials, real MACs, hostnames and campus IPs never enter the repo; private local originals live outside the repo in a separate archive
- Historical handling: [SECURITY.md](https://github.com/yzsm385/JLUGate/blob/main/SECURITY.md)

## Never committed

- `*.pcap` / `*.pcapng` / `*.har` and raw capture text
- `local/`, `**/PRIVATE.md`, `docs/debug_proof/`
- Real student IDs, passwords, MACs, campus IPs, hostnames, digests
- Screenshots / logs containing personal information

## Privacy scan and hooks

```bash
./scripts/quality/privacy-scan.sh   # expect ✅ clean
./scripts/hooks/install-hooks.sh    # once per clone
```

Scan covers capture files, non-synthetic MACs, suspicious IPv4, `.local` hostnames, student-ID-like numbers and unregistered 32-char digests. On a hit, review and sanitize or move out of the repo.

> Text scanning cannot inspect screenshots/binaries; manually review images before release.

## Credential storage

- Signed production build: JLU Pass password in macOS Keychain (`dev.jlugate.app`)
- Portable/unsigned build: local user-only file (0600)
- Logs and diagnostic exports auto-redact (`stu***`, first three MAC octets)
- Private originals are in the local Archive outside the repo

## Developer ground rules

1. No real-network authentication from the development machine; use 127.0.0.1 mock gateway/portal. Real-device tests are separate.
2. Packet offsets must come from [docs/CHECKLIST.md](https://github.com/yzsm385/JLUGate/blob/main/docs/CHECKLIST.md) / captures—no invented fields.
3. Suspect the environment before credentials: NIC, MAC, DHCP, route.
4. Before release: `make ci` + manual screenshot review + privacy scan.

## Release flow

See [docs/PUBLISH.md](https://github.com/yzsm385/JLUGate/blob/main/docs/PUBLISH.md). Never upload a package or post an Issue containing real personal data; use redacted diagnostics and review them.

Related: [FAQ](FAQ.en) · [Contributing](Contributing.en)
