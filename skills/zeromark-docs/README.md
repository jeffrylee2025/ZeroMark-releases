# zeromark-docs — 让各类 Agent 生成 ZeroMark 能排版的 md

给 AI 工具用的写作规范：产出的 Markdown 在 ZeroMark 里会自动排成带编号的章节、卡片、指标表，图会画成真正的矢量图，而不是等宽字符拼出来的「文本图」。

同一条规则对所有工具都成立：**图用 `mermaid` / `echarts` / `dot` / `vega-lite` / `markmap` 代码块；表用标准 Markdown 表格，不写进代码块、不用空格对齐。**

## 文件

| 文件 | 作用 |
|---|---|
| `SKILL.md` | 主文件，Claude Code 的 skill 格式，也是所有工具都该读的那份 |
| `references/diagrams.md` | 十种图的模板和常见错误，画图前读 |
| `references/example.md` | 一份完整示例，用到全部组件和五种图 |
| `all-in-one.md` | 上面三份拼成的单文件，给只能贴提示词的工具用（由 `build-bundle.sh` 生成） |
| `build-bundle.sh` | 重新生成 `all-in-one.md` |

## 各工具怎么装

### Claude Code

用户级，所有项目可用：

```bash
cp -R skills/zeromark-docs ~/.claude/skills/
```

只给某一个项目用：把 `skills/zeromark-docs` 放进那个项目的 `.claude/skills/`。skill 靠 `SKILL.md` 里的 `description` 自动触发，写 md 时会自己用上。

### Codex CLI / Cursor / 其他读 `AGENTS.md` 的工具

在项目根目录的 `AGENTS.md` 里加一行（别的项目照着加）：

```markdown
写 .md 文档、画架构图/流程图/数据图表、做表格之前，先读 `skills/zeromark-docs/SKILL.md`。
图用 mermaid / echarts / dot / vega-lite / markmap 代码块，表用标准 Markdown 表格，不要用字符拼。
```

如果 skill 不在项目里，把路径换成实际位置，或者直接贴 `all-in-one.md` 的全文。

### Cursor 的 rules

`.cursor/rules/zeromark-docs.mdc`：

```markdown
---
description: 生成 Markdown 文档、图表、表格时按 ZeroMark 的写法
alwaysApply: false
---

先读 skills/zeromark-docs/SKILL.md，按里面的写法和自查清单产出文档。
图用 mermaid / echarts / dot / vega-lite / markmap 代码块；表用标准 Markdown 表格，不要写进代码块用空格对齐。
```

### Gemini CLI

在 `GEMINI.md` 里写和 `AGENTS.md` 相同的一行。

### GitHub Copilot

在 `.github/copilot-instructions.md` 里写和 `AGENTS.md` 相同的一行。

### 只能贴提示词的工具（网页版对话、自定义 GPT、其他 SaaS）

把 `all-in-one.md` 的全文贴进系统提示 / 自定义指令 / 项目知识里。它已经包含了三份文件的内容，不依赖文件路径。

## 改完怎么验证

1. `./build-bundle.sh` 重新生成 `all-in-one.md`；
2. 随便让一个 Agent 按「写一份带架构图和指标表的方案」生成一篇 md；
3. 用 ZeroMark 打开：架构图应该是画的图（不是字符框），表格应该能排序、能看全文，二级标题应该有编号。

## 维护

- 规则只写在 `SKILL.md` 和 `references/` 里，入口文件（`AGENTS.md`、rules、`GEMINI.md`）只放一两句指路，不复制正文，免得改了这边忘了那边。
- 新增图表类型时，改 `references/diagrams.md` 的目录和对应小节，再跑一次 `build-bundle.sh`。
