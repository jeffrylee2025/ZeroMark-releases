<p align="center">
  <img src="docs/images/icon.png" width="128" alt="ZeroMark icon">
</p>

<h1 align="center">ZeroMark</h1>

<p align="center"><b>Open a Markdown file and see a polished page, charts included.</b><br>A Markdown reader and editor for macOS.</p>

<p align="center">
  <a href="https://github.com/jeffrylee2025/ZeroMark-releases/releases/latest"><img src="https://img.shields.io/badge/Download-for%20macOS-b5513f?style=for-the-badge&logo=apple&logoColor=white" alt="Download for macOS"></a>
</p>

<p align="center">macOS 15+ · Apple silicon · Free · Works offline</p>

<p align="center"><a href="README.md">中文</a> | English</p>

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/hero-light.png">
  <img src="docs/images/hero-dark.png" alt="ZeroMark web view: a quarterly report laid out as cards, a metrics table and charts">
</picture>

## Why

- Plans and reports written by AI come as Markdown, and their flowcharts and charts show up as code blocks in ordinary previews.
- To share them, you end up copying everything into Word or PowerPoint and formatting it again.
- The alternatives are installing a heavyweight editor, setting up a knowledge base, or converting files back and forth.

**ZeroMark's approach**: double-click the .md file. You don't change a word, and you get a formatted page.

## Highlights

### Web view: reports format themselves

Sections, key points and tables are laid out as cards and sections, with a table of contents. Heading numbers are kept exactly as you wrote them.

<img src="docs/images/feature-web.png" width="860" alt="Web view">

### Five kinds of diagrams, rendered

Mermaid, ECharts, Graphviz, Vega-Lite and Markmap mind maps. Click a diagram, then scroll to zoom and drag to pan. Anything that can't be rendered is shown as source, so nothing is lost.

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/feature-diagrams-light.png">
  <img src="docs/images/feature-diagrams-dark.png" alt="Five diagram types">
</picture>

### Edit on the left, live preview on the right

⌘S saves. If the file was changed elsewhere, ZeroMark warns you instead of overwriting it.

<img src="docs/images/feature-edit.png" width="860" alt="Edit view">

### Also

- **Four views**: Web, Reader (long-form typesetting), Source and Edit. Switch with ⌘1–⌘4.
- **Dark and light**: follows the system by default; switch in View → Appearance or with the ☀/☾ button at the top right.
- **Math, tables, footnotes, callouts, task lists** and other common syntax.
- **Tabs**: open several files in one window.
- **Zoom**: ⌘+ / ⌘− / ⌘0, just like Safari. Each file remembers its own zoom level.
- **Images and links**: local images next to the document are shown; .md links open in a new tab, web links in your default browser.

The interface is currently in Chinese.

## Install

1. Download **ZeroMark-x.y.z.dmg** (recommended) or `.zip` from [Releases](https://github.com/jeffrylee2025/ZeroMark-releases/releases/latest).
2. Open the dmg and drag **ZeroMark** into the Applications folder; or unzip and drag ZeroMark.app into Applications.
3. Double-click ZeroMark in Applications. The first time, macOS says it can't verify the developer. Click Done.
4. Open System Settings → Privacy & Security, scroll to the bottom and click Open Anyway next to "ZeroMark was blocked". Enter your password. From then on it opens normally.

**Make it the default app for .md files**: select a .md file in Finder → Get Info → Open with: ZeroMark → Change All….

> **Requirements**: macOS 15+, Apple silicon (M1 or later)

## FAQ

<details>
<summary>Why does macOS block it the first time?</summary>

ZeroMark is a free tool made by an individual developer and isn't yet signed with a paid Apple Developer ID or notarized, so macOS stops it once. Step 3 above takes care of it.
</details>

<details>
<summary>Does it run on Intel Macs?</summary>

Not yet. It requires Apple silicon (M1 or later) and macOS 15 or later.
</details>

<details>
<summary>Is it free?</summary>

Yes. Open-source components and their licenses are listed in 第三方许可.md (Third-party licenses) in the disk image, and in the app under ZeroMark → 第三方许可.
</details>

<details>
<summary>Does it upload my documents?</summary>

No. ZeroMark never goes online and doesn't collect or upload anything. Your documents are only read and written on your Mac.
</details>

<details>
<summary>How do I verify the download?</summary>

Each release includes a `.sha256` file. In Terminal, run:

```bash
shasum -a 256 ZeroMark-1.0.0.dmg
```

The output should match the value in the `.sha256` file.
</details>

## Feedback

Please open an [issue](../../issues) for bugs and suggestions.

© 2026 ZeroDay
