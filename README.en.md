<p align="center">
  <img src="docs/images/icon.png" width="128" alt="ZeroMark icon">
</p>

<h1 align="center">ZeroMark</h1>

<p align="center"><b>Open a Markdown file and see a polished page, charts included.</b><br>A Markdown reader and editor for macOS. Reading is free.</p>

<p align="center">
  <a href="https://github.com/jeffrylee2025/ZeroMark-releases/releases/latest"><img src="https://img.shields.io/badge/Download-free%20version-b5513f?style=for-the-badge&logo=apple&logoColor=white" alt="Download the free version"></a>
</p>

<p align="center">macOS 15+ · Apple silicon · Free reading · No data uploaded</p>

<p align="center"><a href="README.md">中文</a> | English</p>

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/hero-light.png">
  <img src="docs/images/hero-dark.png" alt="ZeroMark reading view: a quarterly report laid out as cards, a metrics table and charts">
</picture>

## Why

- Plans and reports written by AI come as Markdown, and their flowcharts and charts show up as code blocks in ordinary previews.
- To share them, you end up copying everything into Word or PowerPoint and formatting it again.
- The alternatives are installing a heavyweight editor, setting up a knowledge base, or converting files back and forth.

**ZeroMark's approach**: double-click the .md file. You don't change a word, and you get a formatted page.

## Free edition: a complete Markdown reader

### Read it typeset, or plain

Sections, key points and tables are laid out as cards and sections, with a table of contents. Heading numbers are kept exactly as you wrote them. Prefer a clean long-form read? Switch to Plain at the top right. Same file, two ways to look at it.

<img src="docs/images/feature-web.png" width="860" alt="Reading view, typeset (free edition)">

### Five kinds of diagrams, rendered

Mermaid, ECharts, Graphviz, Vega-Lite and Markmap mind maps. Click a diagram, then scroll to zoom and drag to pan. Anything that can't be rendered is shown as source, so nothing is lost. (Free edition)

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/feature-diagrams-light.png">
  <img src="docs/images/feature-diagrams-dark.png" alt="Five diagram types (free edition)">
</picture>

## Pro edition: edit and save

### Editing: one continuous surface

Edit the text directly. There's no "click a block to reveal a text box" layer and no edit/read state to toggle. Select text to get a formatting toolbar. For the parts the editor doesn't handle natively — frontmatter, footnote definitions — click the block and it switches to the source panel.

<img src="docs/images/feature-edit.png" width="860" alt="Editing surface (Pro edition)">

### Three panels, one draft

Switch between the editing surface, the Markdown source, and a split view with the source on the right. Whichever panel you type in, it's the same file. ⌘S saves. If the file was changed elsewhere, ZeroMark warns you instead of overwriting it.

<img src="docs/images/feature-edit-split.png" width="860" alt="Split view: editing surface on the left, read-only source on the right (Pro edition)">

> The Pro edition ships separately and isn't publicly available yet. The free edition does not contain the editor code at all — the editor isn't hidden behind a button, it simply isn't in the package.

## Compare

| | Free | Pro |
|---|---|---|
| Reading: typeset layout, table of contents | ✓ | ✓ |
| Reading: plain long-form | ✓ | ✓ |
| Five diagram types, diagram zoom | ✓ | ✓ |
| Dark / light, tabs, document zoom | ✓ | ✓ |
| Editing surface (WYSIWYG) | — | ✓ |
| Source editing and saving | — | ✓ |
| Split view | — | ✓ |
| Price | Free | Announced later |

## Also

- **Two views**: Reading and Edit, switch with ⌘1 / ⌘2.
- **Dark and light**: follows the system by default; switch in View → Appearance or with the ☀/☾ button at the top right.
- **Math, tables, footnotes, callouts, task lists** and other common syntax.
- **Tabs**: open several files in one window.
- **Zoom**: ⌘+ / ⌘− / ⌘0, just like Safari. Each file remembers its own zoom level.
- **Images and links**: local images next to the document are shown; .md links open in a new tab, web links in your default browser.

The interface is currently in Chinese.

## Install

You're downloading the free edition. The Pro edition is distributed separately and isn't publicly available yet.

1. Download **ZeroMark-x.y.z.dmg** (recommended) or `.zip` from [Releases](https://github.com/jeffrylee2025/ZeroMark-releases/releases/latest).
2. Open the dmg and drag **ZeroMark** into the Applications folder; or unzip and drag ZeroMark.app into Applications.
3. Double-click ZeroMark in Applications. The first time, macOS says it can't verify the developer. Click Done.
4. Open System Settings → Privacy & Security, scroll to the bottom and click Open Anyway next to "ZeroMark was blocked". Enter your password. From then on it opens normally.

**Make it the default app for .md files**: select a .md file in Finder → Get Info → Open with: ZeroMark → Change All….

> **Requirements**: macOS 15+, Apple silicon (M1 or later)

## FAQ

<details>
<summary>What's the difference between the free and Pro editions?</summary>

The free edition is a complete reader: typeset or plain rendering, five diagram types, themes, zoom and tabs. The Pro edition adds editing: the editing surface, Markdown source and split view, plus saving.
</details>

<details>
<summary>How do I get the Pro edition, and how much does it cost?</summary>

It's in preparation. Pricing and purchasing details will be announced here.
</details>

<details>
<summary>Why does macOS block it the first time?</summary>

ZeroMark is a tool made by an individual developer and isn't yet signed with a paid Apple Developer ID or notarized, so macOS stops it once. Step 3 above takes care of it.
</details>

<details>
<summary>Does it run on Intel Macs?</summary>

Not yet. It requires Apple silicon (M1 or later) and macOS 15 or later.
</details>

<details>
<summary>Is it free?</summary>

The free edition is. Open-source components and their licenses are listed in 第三方许可.md (Third-party licenses) in the disk image, and in the app under ZeroMark → 第三方许可.
</details>

<details>
<summary>Does it upload my documents?</summary>

No. ZeroMark doesn't collect or upload anything. Your documents are only read and written on your Mac. The only network access is loading remote images your document links to (`https://…`), the same way a browser shows images on a web page: download only, nothing sent.
</details>

<details>
<summary>How do I verify the download?</summary>

Each release includes a `.sha256` file. In Terminal, run:

```bash
shasum -a 256 ZeroMark-1.1.0.dmg
```

The output should match the value in the `.sha256` file.
</details>

## Feedback

Please open an [issue](../../issues) for bugs and suggestions.

© 2026 ZeroDay
