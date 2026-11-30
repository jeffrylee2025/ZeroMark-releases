<p align="center">
  <img src="docs/images/icon.png" width="128" alt="ZeroMark 图标">
</p>

<h1 align="center">ZeroMark</h1>

<p align="center"><b>把 Markdown 打开就是排好版、带图表的页面。</b><br>macOS 上的 Markdown 阅读和编辑工具。</p>

<p align="center">
  <a href="https://github.com/jeffrylee2025/ZeroMark-releases/releases/latest"><img src="https://img.shields.io/badge/下载-macOS%20版-b5513f?style=for-the-badge&logo=apple&logoColor=white" alt="下载 macOS 版"></a>
</p>

<p align="center">macOS 15+ · Apple 芯片 · 免费 · 不联网</p>

<p align="center">中文 | <a href="README.en.md">English</a></p>

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/hero-light.png">
  <img src="docs/images/hero-dark.png" alt="ZeroMark 网页视图：一份运营复盘自动排成卡片、指标表和图表">
</picture>

## 为什么做它

- AI 写的方案、汇报都是 Markdown，里面的流程图、图表在普通预览里只是一段代码。
- 想拿去给人看，还得复制进 Word 或 PPT 重新排版。
- 要么装重量级的编辑器、建知识库，要么把文件转来转去。

**ZeroMark 的做法**：双击 .md，不改一个字，看到的就是排好版的页面。

## 特色功能

### 网页视图：汇报类文档自动排版

章节、要点、表格自动排成卡片和分节，带目录。编号用原文写的，不改写。

<img src="docs/images/feature-web.png" width="860" alt="网页视图">

### 五种图表直接画出来

Mermaid、ECharts、Graphviz、Vega-Lite、Markmap 思维导图。单击图表后可以滚轮缩放、拖动。画不出来的内容显示原文，不丢东西。

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/feature-diagrams-light.png">
  <img src="docs/images/feature-diagrams-dark.png" alt="五种图表">
</picture>

### 编辑：左边改原文，右边实时预览

⌘S 保存。文件在别处改过会提示，不会覆盖。

<img src="docs/images/feature-edit.png" width="860" alt="编辑视图">

### 还有

- **四种视图**：网页、阅读（长文排版）、源码、编辑，⌘1–⌘4 切换。
- **深色、浅色**：默认跟随系统，也可以在「显示 → 外观」或右上角 ☀/☾ 切换。
- **公式、表格、脚注、提示框、任务列表**等常见写法都支持。
- **标签页**：多个文件开在同一窗口里。
- **文档缩放**：⌘+ / ⌘− / ⌘0，和 Safari 一样；每个文件记住自己的比例。
- **图片和链接**：显示文档旁边的本地图片；md 链接开成新标签页，网址用默认浏览器打开。

## 下载安装

1. 到 [Releases](../../releases/latest) 下载 **ZeroMark-x.y.z.dmg**（推荐）或 `.zip`。
2. 打开 dmg，把 **ZeroMark** 拖到旁边的「Applications」文件夹；或者解压 zip，把 ZeroMark.app 拖进「应用程序」。
3. 在「应用程序」里双击 ZeroMark。第一次会提示「无法验证开发者」，点「完成」。
4. 打开「系统设置 → 隐私与安全性」，拉到最下面，点「已阻止打开 ZeroMark」旁边的「仍要打开」，输入电脑密码。之后就能正常打开了。

**设为 .md 的默认打开方式**：在访达里选中一个 .md 文件 → 右键「显示简介」→「打开方式」选 ZeroMark →「全部更改…」。

> **系统要求**：macOS 15+，Apple 芯片（M1 及以后）

## 常见问题

<details>
<summary>为什么第一次打开会被系统拦下？</summary>

ZeroMark 是个人开发的免费工具，还没有 Apple 的付费开发者签名和公证，所以系统第一次会拦一下。按上面第 3 步操作一次就行。
</details>

<details>
<summary>支持 Intel 芯片的 Mac 吗？</summary>

暂不支持。目前只支持 Apple 芯片（M1 及以后）、macOS 15 或更新。
</details>

<details>
<summary>收费吗？</summary>

免费使用。用到的开源组件及其许可见安装包里的「第三方许可.md」，App 里也可以从「ZeroMark → 第三方许可」打开。
</details>

<details>
<summary>会上传我的文档吗？</summary>

不会。ZeroMark 不联网，不收集、不上传任何数据，文档只在你的 Mac 上读写。
</details>

<details>
<summary>怎么校验下载的文件？</summary>

每个版本附有 `.sha256` 文件。在终端里运行：

```bash
shasum -a 256 ZeroMark-1.0.0.dmg
```

输出应和 `.sha256` 文件里的值一致。
</details>

## 反馈

问题和建议请在 [Issues](../../issues) 里提。

© 2026 ZeroDay
