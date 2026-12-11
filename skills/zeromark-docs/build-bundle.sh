#!/usr/bin/env bash
# 把 SKILL.md 和 references/ 拼成一个单文件 all-in-one.md，
# 给只能贴提示词、读不到文件的 Agent 工具用（网页版对话、自定义 GPT 等）。
# 改完 SKILL.md 或 references/ 后跑一次：./build-bundle.sh
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
out="$dir/all-in-one.md"

# 去掉文件里第一个 H1（单文件版用自己的大标题，正文和附件的标题不重复）
drop_first_h1() {
  awk 'BEGIN{done=0} !done && /^# / {done=1; next} {print}'
}
strip_frontmatter() {  awk 'BEGIN{n=0}
       n==0 && /^---$/ {n=1; next}
       n==1 && /^---$/ {n=2; next}
       n!=1 {print}' "$1"
}

{
  echo "# 写给 ZeroMark 的 Markdown（单文件版）"
  echo
  echo "> 这份文件由 build-bundle.sh 从 SKILL.md 和 references/ 生成，不要手改。"
  echo "> 用法：整篇贴进系统提示、自定义指令或项目知识里；产出 .md 时逐条照做。"
  echo
  strip_frontmatter "$dir/SKILL.md" | drop_first_h1
  echo
  echo "---"
  echo
  echo "# 附一：图表模板"
  echo
  # diagrams.md 自带 H1，换成上面这行，免得单文件里出现两级标题
  strip_frontmatter "$dir/references/diagrams.md" | drop_first_h1
  echo
  echo "---"
  echo
  echo "# 附二：完整示例"
  echo
  strip_frontmatter "$dir/references/example.md"
} > "$out"

printf '已生成 %s（%s 行）\n' "$out" "$(wc -l < "$out" | tr -d ' ')"
