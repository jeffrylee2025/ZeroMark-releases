<p align="center">
  <img src="docs/images/icon.png" width="128" alt="ZeroMark 图标">
</p>

<h1 align="center">ZeroMark</h1>

<p align="center"><b>把 Markdown 打开就是排好版、带图表的页面。</b><br>macOS 上的 Markdown 阅读与编辑工具，阅读免费。</p>

<p align="center">
  <a href="https://github.com/jeffrylee2025/ZeroMark-releases/releases/latest"><img src="https://img.shields.io/badge/下载-免费版-b5513f?style=for-the-badge&logo=apple&logoColor=white" alt="下载免费版"></a>
</p>

<p align="center">macOS 15+ · Apple 芯片 · 阅读免费 · 不上传数据</p>

<p align="center">中文 | <a href="README.en.md">English</a></p>

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/hero-light.png">
  <img src="docs/images/hero-dark.png" alt="ZeroMark 阅读视图：一份运营复盘自动排成卡片、指标表和图表">
</picture>

## 为什么做它

- AI 写的方案、汇报都是 Markdown，里面的流程图、图表在普通预览里只是一段代码。
- 想拿去给人看，还得复制进 Word 或 PPT 重新排版。
- 要么装重量级的编辑器、建知识库，要么把文件转来转去。

**ZeroMark 的做法**：双击 .md，不改一个字，看到的就是排好版的页面。

## 免费版：一个完整的阅读器

### 阅读：排好版，或者原样

章节、要点、表格自动排成卡片和分节，带目录，编号用原文写的，不改写。想读干净的长文，右上角一键切到「原样」。同一份文件，两种看法随时换。

<img src="docs/images/feature-web.png" width="860" alt="阅读视图：组件排版（免费版）">

### 五种图表直接画出来

Mermaid、ECharts、Graphviz、Vega-Lite、Markmap 思维导图。单击图表后可以滚轮缩放、拖动。画不出来的内容显示原文，不丢东西。（免费版）

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/feature-diagrams-light.png">
  <img src="docs/images/feature-diagrams-dark.png" alt="五种图表（免费版）">
</picture>

## 专业版：能改，也能存

### 编辑：一整片编辑面

正文直接改，没有「点开某块才出现文本框」的层级，也没有编辑态与非编辑态。选中文字浮出格式工具栏；文件头、脚注定义这类编辑器不认识的原文，点一下就切到源码面板去改。

<img src="docs/images/feature-edit.png" width="860" alt="编辑面（专业版）">

### 三块面板，同一份草稿

编辑面、源码、分屏（左边写、右边对照原文）随时切换，在哪块改都是同一个文件。⌘S 保存，文件在别处改过会提示，不会覆盖。

<img src="docs/images/feature-edit-split.png" width="860" alt="分屏：左边编辑面，右边只读源码（专业版）">

> 专业版单独分发：目前不公开下载，也没有购买入口，准备好之后在这里公布。免费版安装包里不含编辑器代码——不是把按钮藏起来，是编辑器整块不在包里。

## 版本对比

| | 免费版 | 专业版 |
|---|---|---|
| 阅读：组件排版、目录 | ✓ | ✓ |
| 阅读：原样长文 | ✓ | ✓ |
| 五种图表、图表缩放 | ✓ | ✓ |
| 深色 / 浅色、标签页、文档缩放 | ✓ | ✓ |
| 编辑面（所见即所得） | — | ✓ |
| 源码编辑与保存 | — | ✓ |
| 分屏对照 | — | ✓ |
| 价格 | 免费 | 另行公布 |

## 还有

- **两个视图**：阅读和编辑，⌘1 / ⌘2 切换。
- **深色、浅色**：默认跟随系统，也可以在「显示 → 外观」或右上角 ☀/☾ 切换。
- **公式、表格、脚注、提示框、任务列表**等常见写法都支持。
- **标签页**：多个文件开在同一窗口里。
- **文档缩放**：⌘+ / ⌘− / ⌘0，和 Safari 一样；每个文件记住自己的比例。
- **图片和链接**：显示文档旁边的本地图片；md 链接开成新标签页，网址用默认浏览器打开。

## 让 AI 写出 ZeroMark 能排版的文档（zeromark-docs skill）

很多 md 是 AI 对话生成的，常把架构图、流程图画成字符拼的框，把表格写进代码块用空格对齐——ZeroMark 只能当一整块等宽文字显示。[`skills/zeromark-docs`](skills/zeromark-docs) 是一份给各类 Agent 工具用的写作规范，装上后 AI 会改用 ZeroMark 认得的写法：

- **图用代码块**：架构、流程、时序、ER、甘特用 `mermaid`，依赖图用 `dot`，数据图用 `echarts` / `vega-lite`，思维导图用 `markmap`，打开就是可缩放的矢量图；
- **表用标准 Markdown 表格**：能排序、筛选、拖列宽，数字右对齐；
- **结构写法**：编号章节、论点句、能力树、分层图、机制卡片，会自动排成组件。

**怎么用**：

1. 下载 [zeromark-docs.zip](skills/zeromark-docs.zip) 并解压（或直接进 [skills/zeromark-docs](skills/zeromark-docs) 目录取文件）；
2. Claude Code：`cp -R zeromark-docs ~/.claude/skills/`，之后让它写文档会自动用上；
3. Codex、Cursor、Gemini CLI 等：在项目的 `AGENTS.md` 里加一句「写文档前先读 skills/zeromark-docs/SKILL.md」；
4. 只能贴提示词的工具（网页对话、自定义 GPT）：把目录里的 `all-in-one.md` 全文贴进系统提示。

各工具的详细步骤见 [skills/zeromark-docs/README.md](skills/zeromark-docs/README.md)。

## 下载安装

下载的是免费版。专业版单独分发，目前不公开下载。

1. 到 [Releases](../../releases/latest) 下载 **ZeroMark-x.y.z.dmg**（推荐）或 `.zip`。
2. 打开 dmg，把 **ZeroMark** 拖到旁边的「Applications」文件夹；或者解压 zip，把 ZeroMark.app 拖进「应用程序」。
3. 在「应用程序」里双击 ZeroMark。第一次会提示「无法验证开发者」，点「完成」。
4. 打开「系统设置 → 隐私与安全性」，拉到最下面，点「已阻止打开 ZeroMark」旁边的「仍要打开」，输入电脑密码。之后就能正常打开了。

**设为 .md 的默认打开方式**：在访达里选中一个 .md 文件 → 右键「显示简介」→「打开方式」选 ZeroMark →「全部更改…」。

> **系统要求**：macOS 15+，Apple 芯片（M1 及以后）

## 常见问题

<details>
<summary>免费版和专业版有什么区别？</summary>

免费版是完整的阅读器：组件 / 原样两种渲染、五种图表、主题、缩放、标签页。专业版在此基础上加编辑：编辑面、源码、分屏，以及保存。
</details>

<details>
<summary>专业版什么时候出、多少钱？</summary>

专业版单独分发，价格和购买方式确定后会在这里公布。
</details>

<details>
<summary>为什么第一次打开会被系统拦下？</summary>

ZeroMark 是个人开发的工具，还没有 Apple 的付费开发者签名和公证，所以系统第一次会拦一下。按上面第 3 步操作一次就行。
</details>

<details>
<summary>支持 Intel 芯片的 Mac 吗？</summary>

暂不支持。目前只支持 Apple 芯片（M1 及以后）、macOS 15 或更新。
</details>

<details>
<summary>收费吗？</summary>

免费版免费使用。用到的开源组件及其许可见安装包里的「第三方许可.md」，App 里也可以从「ZeroMark → 第三方许可」打开。
</details>

<details>
<summary>会上传我的文档吗？</summary>

不会。ZeroMark 不收集、不上传任何数据，文档只在你的 Mac 上读写。唯一会联网的是显示文档里引用的远程图片（`https://…` 地址），和浏览器打开网页里的图片一样，只下载、不上传。
</details>

<details>
<summary>怎么校验下载的文件？</summary>

每个版本附有 `.sha256` 文件。在终端里运行：

```bash
shasum -a 256 ZeroMark-1.1.0.dmg
```

输出应和 `.sha256` 文件里的值一致。
</details>

## 反馈

问题和建议请在 [Issues](../../issues) 里提。

© 2026 ZeroDay
