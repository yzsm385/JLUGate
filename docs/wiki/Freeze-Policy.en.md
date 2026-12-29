🌐 [中文](Freeze-Policy) · [English](Freeze-Policy.en)

# ❄️ Connection path freeze

The login/connection path is verified and frozen since 0.3.6. Don't casually touch these files while changing UI, copy, sites or Health Check.

## Protected files (10)

**JLUGateNet (6)**

- `Sources/JLUGateNet/DrcomEngine.swift`
- `Sources/JLUGateNet/AuthCoordinator.swift`
- `Sources/JLUGateNet/DatagramChannel.swift`
- `Sources/JLUGateNet/BSDChannel.swift`
- `Sources/JLUGateNet/NWChannel.swift`
- `Sources/JLUGateNet/InterfaceResolver.swift`

**JLUGateCore (4)**

- `Sources/JLUGateCore/DrcomCodec.swift`
- `Sources/JLUGateCore/PacketLayout.swift`
- `Sources/JLUGateCore/DrcomPacket.swift`
- `Sources/JLUGateCore/MD5.swift`

## Rules

1. UI / copy / sites / college / Health Check changes must not touch the files above
2. If a connection change is truly needed:
   - separate commit whose message starts with `[CONN]`
   - update `docs/connection-freeze.sha256` in the same change
   - run `make ci` and attach real-device verification
3. `make ci` runs `scripts/quality/connection-guard.sh` and fails if a protected file differs while the freeze file was not updated

```bash
./scripts/quality/connection-guard.sh
./scripts/quality/connection-guard.sh --freeze   # only after a deliberate connection change
```

## Known failure modes to avoid

| Symptom | Real cause |
|---|---|
| `ldap auth error` / 0x15 forever | old password read at launch and treated as the new input |
| Can't connect after an update | config decode failed silently, account/gateway became empty |
| Auto mode picks wireless | interface selection disturbed by forced-wired/old-lock rules |

See also [Real-Device Test](Real-Device-Test.en), [Privacy](Privacy.en), [Build](Build.en).
