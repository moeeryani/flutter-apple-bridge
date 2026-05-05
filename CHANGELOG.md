# Changelog

All notable changes to Flutter Apple Bridge will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Phase 0: Foundation (November 2025) ✅

#### Added
- Initial project documentation (README, CONTRIBUTING, CODE_OF_CONDUCT, etc.).
- Apache 2.0 License.
- Bilingual README (English + Arabic).
- 6 strategic decisions documented in `docs/DECISIONS.md`.
- 18 lessons learned documented in `docs/LESSONS_LEARNED.md`.
- "Spirit Contract" — collaboration philosophy in `docs/SPIRIT.md`.
- 4 deep competitor analyses (ios-builder, xtool, Odevio, Codemagic).
- Competitive landscape analysis.
- 4 deep technical research files:
  - iOS device communication (pymobiledevice3 + tidevice3).
  - iOS code signing (zsign).
  - GitHub Actions strategy.
  - Flutter iOS build pipeline.
- GitHub Actions workflow template for PoC.
- Issue and PR templates.
- Security policy.

### Phase 1: Proof of Concept 🚧 (In progress)

#### Planned
- Hello World Flutter app working on iPhone from Windows.
- IPA building on GitHub Actions (macos-14 runner).
- Code signing on Windows with zsign.
- Installation on iPhone with tidevice3.
- Hot Reload over USB with `t3 relay` + `flutter attach`.

---

## Version Tags

- `[Unreleased]` — Changes not yet released.
- `[Version]` — Released versions following SemVer.

## Categories

- **Added** — New features.
- **Changed** — Changes in existing functionality.
- **Deprecated** — Soon-to-be removed features.
- **Removed** — Removed features.
- **Fixed** — Bug fixes.
- **Security** — Security improvements.
