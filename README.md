<div align="center">
  <h1><img src="docs/assets/icon.png" alt="" width="42" valign="middle" /> DevKin</h1>
  <p>An all-in-one macOS toolbox for developers</p>

[![GitHub Downloads](https://img.shields.io/github/downloads/lsh2613/homebrew-devkin/total?style=flat-square&label=Downloads)](https://github.com/lsh2613/homebrew-devkin/releases)
[![Latest Release](https://img.shields.io/github/v/release/lsh2613/homebrew-devkin?style=flat-square&label=Version&color=green)](https://github.com/lsh2613/homebrew-devkin/releases/latest)
[![License: EULA](https://img.shields.io/badge/License-EULA-orange.svg?style=flat-square)](./LICENSE.md)

[한국어](./README.ko.md) | [English](./README.md)
</div>

---

## What is DevKin?

![readme.png](./docs/assets/readme.png)

There are small tasks you reach for constantly while coding — checking JSON, encoding Base64, decoding a JWT, formatting SQL. DevKin eliminates the friction of opening a browser tab, finding a site, and typing it in.

DevKin is a native macOS app (Swift · SwiftUI) that bundles the developer tools you use most into one place. macOS 14 Sonoma or later, one universal app for Apple Silicon and Intel Macs.

- **Instant access** — All tools in one place. Open any tool immediately via the `devkin://` deep link
- **Launcher compatible** — Works with the Quick Link feature of third-party launchers like Raycast and Alfred
- **UX** — Handy shortcuts, ⌘L command palette, clipboard auto-fill on deep link, instant conversion as you type, drag-and-drop, per-feature samples, light and dark appearance
- **Local** — Conversions run on your Mac and DevKin never uploads your input. HTML and Markdown previews do load external images, styles, and other resources referenced in the content, and HTML scripts you enable can reach the network.

Bug reports and feature suggestions are welcome at [Issues](https://github.com/lsh2613/homebrew-devkin/issues). Direct contact: devkin.2605@gmail.com

---

## Features

| Feature | Description | Deep Link |
|---------|-------------|-----------|
| JSON Converter | Visualize JSON as a navigable tree. Text and key-path search, error location, Auto-fix | `devkin://json` |
| SQL Formatter | Auto-format SQL queries. Keyword case, indent options, syntax highlighting | `devkin://sql` |
| Text Diff | Compare two texts line-by-line and word-by-word, highlighting additions, deletions, and changes | `devkin://diff` |
| Text Inspector | Character count, code points, words, lines, and byte size by encoding | `devkin://text` |
| Regex Tester | Test regular expressions with live match visualization. 6 flags, capture groups, built-in cheatsheet | `devkin://regex` |
| Base64 String Converter | Two-way conversion between plain text and Base64 strings | `devkin://base64-string` |
| Base64 Image Converter | Encode images to Base64 or decode Base64 back into an image. Drag-and-drop, live preview | `devkin://base64-image` |
| JWT Converter | Decode, verify, and sign JWT tokens. Supports HS/RS/ES/PS/EdDSA | `devkin://jwt` |
| QR Code Converter | Generate QR codes (URL/WiFi/vCard, etc.) or decode from an image. Export as PNG/SVG | `devkin://qr` |
| Byte Converter | Enter a value in any unit and watch it convert across every unit instantly | `devkin://byte` |
| Length Converter | Enter a length in any unit and watch it convert across every unit instantly | `devkin://length` |
| Base Converter | Enter a value in one base and watch it convert to all other bases instantly. Custom base 2–36 supported | `devkin://base` |
| Time Converter | Convert between UTC, KST, and Unix time, with Local time shown as output. Unit toggle (s/ms), custom format | `devkin://time` |
| Markdown Preview | Live Markdown rendering. GitHub-Flavored Markdown, copy as HTML | `devkin://md` |
| HTML Preview | Render HTML source instantly. Scripts off by default, optional script execution without access to the app | `devkin://html` |

Deep links work from anywhere — terminal, Raycast, Alfred, browser address bar.

```bash
open devkin://json   # Open JSON Converter directly from the terminal
```

> Opening a feature through a deep link auto-fills the input with whatever you copied to the clipboard. Clicking a feature directly in the sidebar does not auto-fill.

---

## Feature Preview

<table>
  <tr>
    <th width="50%" valign="top">
      JSON
      <img src="docs/assets/json.png" alt="json" />
    </th>
    <th width="50%" valign="top">
      Diff
      <img src="docs/assets/diff.png" alt="diff" />
    </th>
  </tr>
  <tr>
    <th width="50%" valign="top">
      JWT
      <img src="docs/assets/jwt.png" alt="jwt" />
    </th>
    <th width="50%" valign="top">
      Regex
      <img src="docs/assets/regex.png" alt="regex" />
    </th>
  </tr>
</table>

---

## Installation

### Homebrew (recommended)

```bash
brew trust lsh2613/devkin && brew install --cask lsh2613/devkin/devkin
```

Update:

```bash
brew trust lsh2613/devkin && brew upgrade --cask devkin
```

> `brew trust` is required once because DevKin ships from a third-party tap; Homebrew refuses to load casks from untrusted taps. Trusting it again on later runs is harmless.

### Direct download

Download the `.dmg` from [GitHub Releases](https://github.com/lsh2613/homebrew-devkin/releases/latest) and drag it to `/Applications`.

> **Unsigned build and macOS Gatekeeper**  
> DevKin is not signed with an Apple Developer ID and is not notarized by Apple; the app carries only an ad-hoc signature. The Homebrew cask verifies the download against a fixed SHA-256 and then removes the quarantine attribute — this is not an Apple identity check.  
> If you install the `.dmg` directly and see "Apple cannot verify the developer" on first launch,  
> go to **System Settings → Privacy & Security → Open Anyway**. Download only from the official [GitHub Releases](https://github.com/lsh2613/homebrew-devkin/releases).

---

## Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `⌘ L` | Open the feature & command palette (`⌘ Enter` opens the result in a new tab) |
| `⌘ K` | Clear the current feature's input |
| `⌘ F` | Search within the current feature's content (`Enter` / `⇧ Enter` next / previous, `Esc` closes) |
| `⌘ 1` | Expand / collapse the sidebar; focus moves to the feature list when expanded, to the feature page when collapsed |
| `⌘ T` | Duplicate the current tab (feature and input) |
| `⌘ W` | Close the current tab; closes the window if it is the last tab |
| `⌘ ⇧ [` / `⌘ ⇧ ]` | Switch to the previous / next tab; then `Esc` or `Enter` moves focus to the feature page |
| `↑` / `↓` | Move between items in the feature list and the palette |
| `Enter` | Open the selected feature from the list, or the selected palette result |
| `Esc` | Move focus from the feature list to the feature page, or close the palette |
| `Tab` | Cycle to the next element within the current area (sidebar or feature page) |
| Type any character | In the feature list, typing opens the palette and continues the search |

---

## Requirements

- macOS 14 Sonoma or later
- Apple Silicon and Intel Macs (one universal app)

> Since 2.0.0, DevKin is a native Swift app. On macOS 13 or earlier the cask refuses to install or upgrade, so those Macs stay on 1.x. Settings saved by 1.x (language, sidebar, deep-link options) are not carried over and reset once after upgrading.

---

## Feedback & Contact

Bug reports and feature suggestions are welcome at [Issues](https://github.com/lsh2613/homebrew-devkin/issues).  
Direct contact: devkin.2605@gmail.com
