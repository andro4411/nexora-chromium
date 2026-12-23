# NEXORA Chromium

The open-source Chromium engine of [NEXORA](https://nexora.com/), the free
antidetect browser. Built on top of
[Apostate](https://github.com/heretic-tech/apostate).

[Releases](https://github.com/andro4411/nexora-chromium/releases) ·
[NEXORA](https://nexora.com) · [License](LICENSE)

## What it is

A patched Chromium 159 that composes a complete, consistent machine from a
fingerprint seed: platform, GPU and WebGL, screen, CPU and memory, fonts,
media devices, locale and timezone. The same seed gives the same machine on
every launch, and pages read that machine from every context with no
automation trace. Web-facing identity is Chrome's.

The NEXORA desktop app uses it for the **NEXORA Chromium** option when
you create a Chrome profile.

## Status

| Platform | Build |
| --- | --- |
| Windows x64 | [`v159.0.8154.34-nexora.1`](https://github.com/andro4411/nexora-chromium/releases/tag/v159.0.8154.34-nexora.1), built by NEXORA from this repository |
|  [`v159.0.8154.34-nexora.1`](https://github.com/andro4411/nexora-chromium/releases/tag/v159.0.8154.34-nexora.1), built by NEXORA from this repository (ad-hoc signed) |
|  [`v159.0.8154.34-nexora.1`](https://github.com/andro4411/nexora-chromium/releases/tag/v159.0.8154.34-nexora.1), built by NEXORA from this repository (ad-hoc signed) |
|  [`v159.0.8154.34-nexora.1`](https://github.com/andro4411/nexora-chromium/releases/tag/v159.0.8154.34-nexora.1), built by NEXORA from this repository |

Each release names its source revision, and
[`build/MANIFEST.lock`](build/MANIFEST.lock) records the Chromium commit,
patch series, toolchain and output hashes of the latest build.

## Launch switches

```text
chrome.exe --user-data-dir=PROFILE_DIR --fingerprint=42 --fingerprint-platform=windows
```

| Switch | Effect |
| --- | --- |
| `--fingerprint=SEED` | Composes the machine from the seed |
| `--fingerprint-platform=windows\|macos\|linux` | Persona platform |
| `--fingerprint-timezone`, `--fingerprint-locale` | Clock and language, usually matched to the proxy |
| `--fingerprint-screen-width`, `--fingerprint-screen-height` | Screen size |
| `--fingerprint-explain` | Prints the machine a launch would present |

The full list is in [`docs/reference/switches.mdx`](docs/reference/switches.mdx).

## Building

`scripts/` has one script per step: `bootstrap.sh`, `fetch-sources.sh`,
`apply-patches.sh`, `configure.sh`, `build.sh`, `smoke-binary.sh` and
`package-artifact.sh`. A Windows build needs Visual Studio 2022 Build Tools
(C++ tools and ATL), about 70 GB of free disk and several hours on a large
machine. `scripts/provision-windows-toolchain.sh` installs the pinned Windows
SDK.

| Path | Holds |
| --- | --- |
| `patches/` | The Chromium changes, applied in the order `patches/series` lists |
| `build/`, `scripts/` | Pinned build inputs and the build, release and check scripts |
| `resources/`, `corpus/`, `capture/` | The machine catalogue, measured GPU families and capture tools |
| `tests/` | The browser test suite |
| `docs/` | Reference documentation |

## Upstream updates

The project linked above is the `upstream` remote. Upstream releases are
merged deliberately on an update branch, keeping NEXORA's branding and
packaging changes, then built, tested and reviewed before a new release.

## License

GPL-3.0. See [LICENSE](LICENSE).
