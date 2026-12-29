🌐 [中文](Real-Device-Test) · [English](Real-Device-Test.en)

# 🧪 Real-device test

> Only on the Mac plugged into the campus Ethernet. The dev machine (environment A) does compile/unit tests/mock gateway; this procedure assumes you're at the wired campus Mac (environment B).

## 0. Prepare

```bash
make release-probe
# artifact: dist/jlugate-probe
lipo -info dist/jlugate-probe
```

Only this binary and a terminal are needed—no Xcode on the real device.

## 1. Read-only diagnosis (3 seconds)

```bash
./jlugate-probe --interfaces
./jlugate-probe --route-check
```

Check four things:

| What | Expected | If not |
|---|---|---|
| Wired MAC | matches registered MAC | register again after swap |
| `ConfigMethod` | `Manual` | DHCP must be switched to manual first |
| Route egress | physical NIC (`en7`, etc.) | `utunN` means proxy hijacked campus subnet |
| Gateway | matches your profile | static parameters wrong |

Extra checks:

```bash
sudo lsof -nP -iUDP:61440
arp -an | grep 10.100.61.3
scutil --dns | grep nameserver | head -5
```

## 2. Link detection (one challenge, no login)

```bash
./jlugate-probe --detect
```

## 3. Login + keepalive

```bash
./jlugate-probe --login \
    --account <account> --password <password> --mac <registered-MAC> --seconds 60
```

## Pass criteria

**Login works and stays online for 10 minutes.**

Attach terminal output and `tcpdump -i en7 -n "udp port 61440"` capture. Full procedure: [docs/runbook.md](https://github.com/yzsm385/JLUGate/blob/main/docs/runbook.md).

> ⚠️ Sanitize logs before sharing—no plaintext passwords, full student IDs, real IPs or MACs. See [Privacy](Privacy.en).
