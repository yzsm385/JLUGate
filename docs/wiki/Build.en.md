🌐 [中文](Build) · [English](Build.en)

# 🛠️ Build & Run

## Layout

- `App/Sources/`: shared App sources for main and Compat builds
- `App/Resources/`: icons and asset catalog
- `App/project.yml`: main XcodeGen config (macOS 26, Liquid Glass)
- `App/Compat/project.yml`: Compat XcodeGen config (macOS 14, defines `JLUGATE_COMPAT`)
- `Sources/JLUGateCore`, `Sources/JLUGateNet`, `Sources/jlugate-probe`
- `Tests/`, `scripts/{app,release,quality,dev,hooks}/`, `gpa/`, `docs/`

## Local build (no Developer account)

Local scripts use ad-hoc signing (cannot be notarized/distributed):

```bash
make app-bundle     # dist/JLU Gate.app (macOS 26, Liquid Glass)
open "dist/JLU Gate.app"

make app-compat     # dist/JLU Gate (Compat).app (macOS 14, regular material)
open "dist/JLU Gate (Compat).app"
```

| | `JLU Gate.app` | `JLU Gate (Compat).app` |
|---|---|---|
| Minimum macOS | 26 | 14 |
| UI | Liquid Glass | `.regularMaterial` |
| Source | `App/Sources/` | same sources with `-DJLUGATE_COMPAT` |
| XcodeGen | `App/project.yml` | `App/Compat/project.yml` |
| Bundle ID | `dev.jlugate.app` | same—don't install both |

`AppearanceCompat.swift` switches with `#if JLUGATE_COMPAT`. The Compat binary must have minos 14.0 (scripts check with `vtool`).

## Optional XcodeGen projects

```bash
brew install xcodegen
cd App        && xcodegen generate && open JLUGate.xcodeproj
cd Compat     && xcodegen generate && open JLUGate.xcodeproj
```

Both reference the local Swift Package at repo root. The Compat project sets `SWIFT_ACTIVE_COMPILATION_CONDITIONS: JLUGATE_COMPAT`.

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
make package          # dist/JLU Gate x.x.x.zip + .dmg
make package-compat   # dist/JLU Gate x.x.x (Compat).zip
```

Scripts: `scripts/app/` builds the app, `scripts/release/` packages it. `.github/workflows/release.yml` runs on `v*` tags and builds both ZIPs into the same GitHub Release; the tag must match root `VERSION`.

## Signing & notarization

Current scripts produce ad-hoc signed builds. Public distribution needs:

1. Apple Developer Program **Developer ID Application** certificate in Keychain
2. Notarization credentials via `xcrun notarytool store-credentials <profile>`
3. Sign app with hardened runtime + timestamp, submit for notarization, staple; configure the Release workflow secrets

Without Developer ID signing/notarization, Gatekeeper blocks the first launch—see [Install](Install.en#if-macos-blocks-the-first-launch). Connection code is protected—see [Freeze Policy](Freeze-Policy.en).

## Pre-release checklist

```bash
make ci
./scripts/quality/privacy-scan.sh
git status
```

- Read [Freeze Policy](Freeze-Policy.en) if touching connection files
- Update user-visible copy in `docs/UI-COPY.md` and `Sources/JLUGateCore/CopyTable-*.swift` for all 3 languages
- Release notes live in `docs/releases/vX.Y.Z.md`
