🌐 [中文](Build) · [English](Build.en)

# 🛠️ Build & Run

## Layout

- `App/Sources/`: the single App source tree (macOS 14+, Liquid Glass on 26+)
- `App/Resources/`: icons and asset catalog
- `App/project.yml`: XcodeGen config (minimum macOS 14)
- `Sources/JLUGateCore`, `Sources/JLUGateNet`, `Sources/jlugate-probe`
- `Tests/`, `scripts/{app,release,quality,dev,hooks}/`, `gpa/`, `docs/`

## Local build (no Developer account)

```bash
make app-bundle     # → dist/JLU Gate.app (menu-bar app, macOS 14+)
open "dist/JLU Gate.app"
```

The default is ad-hoc signing, suitable only for local use—not for distribution.

### One app, two appearances

| | One `JLU Gate.app` |
|---|---|
| Minimum macOS | 14 (Sonoma) |
| Appearance | macOS 26+: Liquid Glass; macOS 14/15: `.regularMaterial` |
| Source | `App/Sources/`, no Compat compilation flag |
| Compatibility mode | Settings toggle, or `JLUGATE_COMPAT=1`, forces regular material on 26+ too |
| Bundle ID | `dev.jlugate.app` |

`AppearanceCompat.swift` chooses glass or regular material at runtime with `#available(macOS 26.0, *)`. The binary must have minos 14.0 and an SDK marker of 26.0 so that 26+ still enables the new appearance.

## Optional XcodeGen project

```bash
brew install xcodegen
cd App && xcodegen generate && open JLUGate.xcodeproj
```

The project references the local Swift Package at repo root.

## Tests

```bash
make test
make self-test
make portal-self-test
make ci
```

See [Quick Start](Quick-Start.en) for all commands.

## Packaging & release

```bash
make package          # builds the APP archive and the DMG
```

Only two installation formats are published, both containing the same app:

| Artifact | Contents | Purpose |
|---|---|---|
| `dist/JLU Gate x.x.x.zip` | `JLU Gate.app` only | Direct use; the in-app updater downloads this archive |
| `dist/JLU Gate x.x.x.dmg` | App, Applications shortcut, uninstaller, short README | First-time installation |

Scripts live in `scripts/release/` and `scripts/app/`. `.github/workflows/release.yml` runs on `v*` tags, builds and validates both formats (version, icons, DMG contents), and uploads `SHA256SUMS.txt`. The tag must match root `VERSION`.

## Signing & notarization

- Local builds are ad-hoc signed by default.
- `make-app-bundle.sh` accepts `JLUGATE_SIGN_IDENTITY` (Developer ID Application) and optional `JLUGATE_SIGN_KEYCHAIN` for hardened-runtime, timestamped signing.
- Public releases need Developer ID signing, Apple notarization and stapling; the GitHub Actions runner needs the matching credentials configured before it can sign automatically.
- For Gatekeeper behavior on unsigned local builds, see [Install](Install.en#if-macos-blocks-the-first-launch). Connection code is protected—see [Freeze Policy](Freeze-Policy.en).

## Pre-release checklist

```bash
make ci
./scripts/quality/privacy-scan.sh
git status
```

- Read [Freeze Policy](Freeze-Policy.en) if touching connection files
- Update user-visible copy in `docs/UI-COPY.md` and `Sources/JLUGateCore/CopyTable-*.swift` for all 3 languages
- Release notes live in `docs/releases/vX.Y.Z.md`
