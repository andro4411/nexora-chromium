# NEXORA Chromium

The open-source Chromium engine of [NEXORA](https://github.com/andro4411/nexora-chromium), the Windows browser engine. Built on top of [Apostate](https://github.com/heretic-tech/apostate).

[Releases](https://github.com/andro4411/nexora-chromium/releases) · [Source](https://github.com/andro4411/nexora-chromium) · [License](LICENSE)

## What it is

A patched Chromium 159 that composes a complete, consistent machine from a fingerprint seed: platform, GPU and WebGL, screen, CPU and memory, fonts, media devices, locale and timezone. The same seed gives the same machine on every launch. Web-facing identity is Chrome's.

The NEXORA desktop app uses it for the **NEXORA Chromium** option when creating a browser profile.

## Supported build

| Platform | Architecture | Status |
| --- | --- | --- |
| Windows | x64 | Supported |

macOS arm64, macOS x64 (Intel), Linux x64 and Linux arm64 are not published build targets.

## Launch switches

```text
chrome.exe --user-data-dir=PROFILE_DIR --fingerprint=42 --fingerprint-platform=windows
```

| Switch | Effect |
| --- | --- |
| `--fingerprint=SEED` | Composes the machine from the seed |
| `--fingerprint-platform=windows` | Windows persona |
| `--fingerprint-timezone`, `--fingerprint-locale` | Clock and language, usually matched to the proxy |
| `--fingerprint-screen-width`, `--fingerprint-screen-height` | Screen size |
| `--fingerprint-explain` | Prints the machine a launch would present |

The full list is in [docs/reference/switches.mdx](docs/reference/switches.mdx).

## Building

`scripts/` has one script per step: `bootstrap.sh`, `fetch-sources.sh`, `apply-patches.sh`, `configure.sh`, `build.sh`, `smoke-binary.sh` and `package-artifact.sh`. A Windows build needs Visual Studio 2022 Build Tools (C++ tools and ATL), about 70 GB of free disk and several hours on a large machine. `scripts/provision-windows-toolchain.sh` installs the pinned Windows SDK.

| Path | Holds |
| --- | --- |
| `patches/` | Chromium changes, applied in the order listed by `patches/series` |
| `build/`, `scripts/` | Pinned build inputs and build, release and check scripts |
| `resources/`, `corpus/`, `capture/` | Machine catalogue, measured GPU families and capture tools |
| `tests/` | Browser test suite |
| `docs/` | Reference documentation |

## Upstream updates

Upstream Chromium/Apostate changes are merged deliberately, keeping NEXORA branding and Windows packaging changes, then built, tested and reviewed before a release.

## License

GPL-3.0. See [LICENSE](LICENSE).
