🌐 [中文](Quick-Start) · [English](Quick-Start.en)

# 🔧 Quick Start (development / testing)

> For end users see [Install](Install.en) and [Usage](Usage.en). This page is for developers and troubleshooting.

## Requirements

- macOS 26+ SDK for the main build (SwiftUI Liquid Glass APIs); deployment target is macOS 14
- Xcode / Swift 6 toolchain
- Python 3 for GPA tools and helper scripts
- Optional: `xcodegen` for Xcode projects, Node.js for GPA student-ID validation

## make commands

```bash
make test             # 250 unit tests: golden vectors, state machine, channels, probes, routing
make core-test        # core tests only
make self-test        # local mock gateway: challenge -> login -> keepalive
make portal-self-test # local mock portal: 302 -> login page -> POST -> 204
make ci               # tests + both self-tests + privacy scan + connection guard
make dump-login       # print the 342-byte login packet offline for offset checks
```

```bash
make build            # swift build
make app-bundle       # dist/JLU Gate.app (main build)
make app-compat       # dist/JLU Gate (Compat).app (macOS 14)
make package          # dist/JLU Gate x.x.x.zip / .dmg (main)
make package-compat   # dist/JLU Gate x.x.x (Compat).zip
```

## Read-only diagnostics: jlugate-probe

```bash
swift run jlugate-probe --interfaces   # NIC / MAC / IPv4
swift run jlugate-probe --route-check  # is 10.100.61.3 egress TUN-hijacked? ConfigMethod Manual?
swift run jlugate-probe --detect       # detect link; sends 1 challenge, no login
swift run jlugate-probe --net-detail   # NIC / route / DNS / VPN snapshot
swift run jlugate-probe --ping         # gateway / public latency (direct vs default)
swift run jlugate-probe --speed        # download speed (direct vs VPN)
```

These commands are read-only. Full real-device procedure: [Real-Device Test](Real-Device-Test.en).

## Repository layout

```
App/                 the only App source tree and XcodeGen configs
  Sources/           shared by main and Compat builds
  Resources/         icons and assets
  project.yml        main: macOS 26, Liquid Glass
  Compat/project.yml compat: macOS 14, JLUGATE_COMPAT
Sources/             JLUGateCore / JLUGateNet / jlugate-probe
Tests/               Swift Testing suites
Tools/               mock gateway, mock portal, research tools
scripts/
  app/               app bundling and icon generation
  release/           portable ZIP / DMG
  quality/           privacy scan, connection-freeze guard
  dev/               local E2E diagnostics
  hooks/             Git hooks
gpa/                 landing page + GPA web tools (assets/docs/data/tools)
docs/                design, development, release docs (index: docs/README.md)
Fixtures/            sanitized protocol fixtures
```

## Before committing

```bash
./scripts/quality/privacy-scan.sh   # must print ✅ clean
./scripts/hooks/install-hooks.sh    # once per clone
```

See [Privacy](Privacy.en), [Freeze Policy](Freeze-Policy.en), [Build](Build.en).
