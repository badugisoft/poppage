# Changelog

All notable changes to **PopPage** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.5.0] - 2026-12-06

### Added
- Per-page **Auto-Reload on Open** option (`autoReloadOnOpen`: Off, Always, or elapsed-time intervals from 5 minutes to 1 day), also configurable in Default Page Settings; skips duplicate reloads when WebKit or the page is already loading or freshly loaded

## [0.4.0] - 2026-12-02

### Added
- Automatic in-app updates powered by **Sparkle 2** (`UpdateManager`), with **Check for Updates…** in App Settings, the status bar context menu, and the application menu, plus toggles for automatic update checking and downloading
- Automated EdDSA-signed `appcast.xml` generation and `Sparkle.framework` embedding/signing in the release workflow

## [0.3.0] - 2026-12-02

### Added
- Per-page **Keep navigated page** option under Links & Navigation (`keepNavigatedPage`); when disabled, opening the popover reloads the original page URL if the current URL has changed
- **Default Page Settings** view in the management sidebar (`PageDefaults` / `PageDefaultsStore`) for Popover Window, Links & Navigation, and Bottom Toolbar defaults applied to newly created pages (also included in JSON settings backup/restore)
- Homebrew Cask installation instructions (`badugisoft/tap/poppage`) in READMEs and GitHub Pages

### Changed
- Updated default settings for new pages: size `360×480`, `rememberSize` / `rememberZoom` / `keepNavigatedPage` disabled, `toolbarOverlay` enabled with `50%` opacity

## [0.2.0] - 2026-11-28

### Added
- Selective website data clearing (Cookies, Storage, Cache) per page in Page Editor and across all pages in App Settings

## [0.1.1] - 2026-11-26

### Fixed
- Fixed an issue where a transient popover (`closeOnFocusLoss`) stopped closing on focus loss or outside clicks after interacting with an HTML `<select>` dropdown inside the page

## [0.1.0] - 2026-11-25

### Added
- Native macOS 14+ menu bar app (`NSStatusItem` + `NSPopover` + persistent `WKWebView`)
- Page management window for adding, editing, reordering, and toggling websites
- Menu bar icon customization: automatic favicon fetching, custom text, or custom image (with template mode)
- Per-page popover behavior: focus-loss auto-close, open/close animation, resizable grip, size/zoom persistence
- Navigation & new window policies (`Do Not Navigate`, `Open in External Browser`, `Navigate in Popover`)
- Custom per-page HTTP/HTTPS request headers (including `User-Agent`)
- Bottom toolbar with Back/Forward, Reload, Zoom controls, adaptive background color, and adjustable overlay opacity
- Popover keyboard shortcuts (`⌘+`, `⌘-`, `⌘0`, `⌘[`, `⌘]`, `⌘R`) with quick-reference popover
- App settings: Launch at Login, in-app language switcher, and JSON settings export/import
- 8 localizations: English, Korean, Simplified Chinese, Japanese, Spanish, German, French, and Klingon
- Signed & notarized macOS `.dmg` and `.zip` release packaging

[Unreleased]: https://github.com/badugisoft/poppage/compare/v0.5.0...HEAD
[0.5.0]: https://github.com/badugisoft/poppage/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/badugisoft/poppage/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/badugisoft/poppage/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/badugisoft/poppage/compare/v0.1.1...v0.2.0
[0.1.1]: https://github.com/badugisoft/poppage/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/badugisoft/poppage/releases/tag/v0.1.0
