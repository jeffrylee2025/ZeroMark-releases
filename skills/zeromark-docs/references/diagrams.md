# 图表模板（ZeroMark 版）

ZeroMark 认这些代码块语言（大小写不敏感）：`mermaid`、`echarts`、`dot`/`graphviz`、`vega-lite`/`vegalite`、`markmap`。其他语言照常显示成代码。

图画不出来时，ZeroMark 显示「图表渲染失败」并展开源码，内容不丢，但读者看到的是错误。下面每节最后都列了最常见的出错原因。

## 目录

1. 架构图（Mermaid flowchart + subgraph），含分层图（层带）
2. 流程图
3. 时序图
4. 状态图
5. ER 图
6. 甘特图
7. 依赖图（Graphviz）
8. 数据图表（ECharts）
9. 统计图（Vega-Lite）
10. 思维导图（Markmap）
11. Mermaid 通用规则（必读）

---

## 1. 架构图

用 `flowchart` + `subgraph` 表达「谁包含谁、谁调用谁」：外层子图是进程或系统边界，内层节点是模块，连线写清方向和协议。

```mermaid
flowchart TB
  subgraph host["桌面客户端进程（Java）"]
    subgraph plugin["order-plugin.jar（插件）"]
      direction LR
      ctx["PluginContext<br>生命周期管理"]
      rpm["WorkerLauncher<br>启动 Worker"]
      panel["WebPanel<br>内嵌浏览器容器"] --> bridge["PageBridge<br>Java ↔ JS 桥"]
      attach["FileShare<br>文件共享"]
    end
  end

  subgraph worker["Worker 独立进程（Node.js）"]
    subgraph mainjs["main.js（打包后 2 MB）"]
      direction LR
      http["HTTP 服务<br>127.0.0.1:随机端口"]
      auth["嵌入式认证<br>session cookie"]
      legacy["旧配置键兼容<br>oldChannel 等"]
    end
    subgraph res["资源目录"]
      direction LR
      skills["skills/<br>40 个技能"]
      experts["experts/<br>4 个专家角色"]
      prompts["resources/prompts/<br>系统提示词"]
      hub["resources/market/<br>技能市场客户端"]
      py["runtimes/py/<br>Python 3.11"]
      rt["runtimes/app/<br>应用运行时"]
    end
  end

  rpm -- "进程启动" --> worker
  bridge <-- "IPC / Bridge" --> http
```

要点：

- 子图写成 `subgraph id["显示标题"]`，id 用英文，标题放引号里。
- 节点文字里换行用 `<br>`，长说明拆成 `名称<br>说明` 两行，比挤在一行好读。
- 子图里写 `direction LR`，没有连线的节点会竖着排，整张图变窄、字更大；顶层用 `TB`。
- 连线可以连到子图：`rpm --> worker` 表示「启动整个进程」。
- 一个节点连多个：`a --> b & c & d`。
- 双向：`a <--> b`，带文字：`a <-- "IPC" --> b`。
- 节点很多（二三十个以上）、连线交叉严重时，改用 Graphviz（第 7 节）。

### 1.1 分层图（层带）

技术栈、系统分层、能力分层这类**一层套一层**的结构，用横向层带画：一层一个 `subgraph`，层内节点横排，层间上下排。这是本项目的标准写法，不要写成同级 bullet 列表，也不要画成一列竖着的窄方框。

```mermaid
flowchart TB
  subgraph L1["产品层"]
    direction LR
    p1["订单平台"] ~~~ p2["品牌与交付"] ~~~ p3["第三方集成"] ~~~ p4["安全与部署"]
  end
  subgraph L2["应用层"]
    direction LR
    a1["应用框架 3.2"] ~~~ a2["插件管理"] ~~~ a3["多渠道通信"] ~~~ a4["浏览器自动化"] ~~~ a5["定时任务"]
  end
  subgraph L3["框架层"]
    direction LR
    f1["编排引擎 2.0"] ~~~ f2["Agent 编排"] ~~~ f3["消息传递"] ~~~ f4["工具调用"] ~~~ f5["状态管理"]
  end
  subgraph L4["协议层"]
    direction LR
    m1["RPC 协议 1.3"] ~~~ m2["工具描述"] ~~~ m3["参数验证"]
  end
  subgraph L5["模型层"]
    direction LR
    l1["Claude"] ~~~ l2["GPT"] ~~~ l3["通义千问"] ~~~ l4["Ollama"]
  end

  L1 --> L2 --> L3 --> L4 --> L5
```

逐行说明：

- `subgraph L1["产品层"]`：id 用 `L1`…`L5`（英文），标题**只写层名**，1–7 个字。
- `direction LR`：层内节点横排。**必须写**，不写就竖着堆，整张图窄成一条。
- `~~~`：不可见连线，只锁住层内的左右顺序，不画出来。不写的话 mermaid 按节点数和连线自己重排，层里的先后会乱。
- `L1 --> L2`：连的是子图 id，画出一条跨层箭头，表示「上层建立在下层之上」。
- 层间只是罗列、没有支撑关系时，用 `L1 ~~~ L2` 把层带排起来，不画箭头。
- 节点文字是一个短词：≤10 字，一件事一个框；版本号跟在名字后面同一行（`应用框架 3.2`），不单独占一个框。
- 每层 ≤6 个节点，多了先合并同类项（「渠道：钉钉、飞书、企微」合成一个框），还多就拆图。

四个常见错误：

| 错误写法 | 后果 |
|---|---|
| `subgraph L1["应用层：Skills、渠道、浏览器、定时任务"]` | 标题撑长，整条层带被标题的宽度决定 |
| `a1["应用框架 3.2：个人助理产品，负责 插件管理与多渠道通信"]` | 节点被撑成又高又窄的方块，中文挤成一列 |
| 忘写 `direction LR` | 层内节点竖排，整张图退化成一列 |
| 每层只画一个节点，把该层所有模块塞进节点文字 | 结构丢了：读者看不出层里有几个模块 |

## 2. 流程图

```mermaid
flowchart LR
  start(["提交申请"]) --> check{"金额 > 5 万？"}
  check -- "是" --> review["主管复核"] --> pay["财务付款"]
  check -- "否" --> pay
  pay --> done(["结束"])
  review -. "驳回" .-> start
```

形状：`["矩形"]`、`("圆角")`、`(["跑道"])`、`{"判断"}`、`[("数据库")]`。虚线 `-.->`，粗线 `==>`。

## 3. 时序图

```mermaid
sequenceDiagram
  autonumber
  participant U as 用户
  participant W as 网页
  participant S as 服务端
  U->>W: 点击保存
  W->>S: PUT /api/md（If-Match）
  alt 文件没被改过
    S-->>W: 200 新 ETag
  else 别处改过
    S-->>W: 412 冲突
    W->>U: 提示载入外部版本
  end
```

`->>` 实线箭头（请求），`-->>` 虚线箭头（返回）。分支 `alt / else / end`，循环 `loop … end`，备注 `Note over A,B: 文字`。消息文字里不要用分号 `;`（会被当成换行），换成中文「；」。

## 4. 状态图

```mermaid
stateDiagram-v2
  [*] --> 草稿
  草稿 --> 审批中: 提交
  审批中 --> 已通过: 同意
  审批中 --> 草稿: 驳回
  已通过 --> [*]
```

## 5. ER 图

```mermaid
erDiagram
  USER ||--o{ ORDER : "下单"
  ORDER ||--|{ ORDER_ITEM : "包含"
  PRODUCT ||--o{ ORDER_ITEM : "被购买"
  USER {
    string id PK
    string name
  }
  ORDER {
    string id PK
    string user_id FK
    date created_at
  }
```

实体名用英文（大写加下划线），关系说明放引号里可以写中文。

## 6. 甘特图

```mermaid
gantt
  title Q4 计划
  dateFormat YYYY-MM-DD
  section 物流
  华东仓扩容      :a1, 2026-10-01, 30d
  拣货排班优化    :after a1, 20d
  section 会员
  年卡续费提醒    :2026-10-15, 25d
```

## 7. 依赖图（Graphviz）

节点多、要自动排布时用。语言写 `dot`。

```dot
digraph G {
  rankdir=LR;
  node [shape=box, style=rounded];
  商城 -> 订单服务 -> 仓储系统 -> 快递接口;
  订单服务 -> 会员中心;
  会员中心 -> 推荐引擎 -> 商城;
  subgraph cluster_core { label="核心域"; 订单服务; 会员中心; }
}
```

中文节点名可以直接写；含空格、标点的写成 `"节点 名称"`。分组用 `subgraph cluster_xxx { label="…"; … }`（名字必须以 `cluster` 开头才会画框）。

## 8. 数据图表（ECharts）

内容是**纯 JSON**（ECharts 的 option）：双引号、不能有注释、不能有尾逗号、不能写函数。高度用顶层 `"height": 400` 指定（默认 360）。

```echarts
{
  "tooltip": { "trigger": "axis" },
  "legend": { "data": ["今年", "去年"] },
  "xAxis": { "type": "category", "data": ["7月", "8月", "9月"] },
  "yAxis": { "type": "value", "name": "万元" },
  "series": [
    { "name": "今年", "type": "bar", "data": [68, 96, 69], "label": { "show": true, "position": "top" } },
    { "name": "去年", "type": "line", "smooth": true, "data": [55, 72, 55] }
  ]
}
```

饼图：

```echarts
{
  "tooltip": { "trigger": "item", "formatter": "{b}：{c}（{d}%）" },
  "series": [{
    "type": "pie", "radius": ["40%", "70%"],
    "data": [
      { "name": "文学", "value": 78 },
      { "name": "社科", "value": 52 },
      { "name": "童书", "value": 46 }
    ]
  }]
}
```

不用写颜色，ZeroMark 会套自己的配色，深浅色自动切换。格式化用字符串模板：`{a}` 系列名、`{b}` 类目、`{c}` 数值、`{d}` 百分比。

## 9. 统计图（Vega-Lite）

数据必须写在 `data.values` 里（ZeroMark 不联网取数据）。宽度写 `"width": "container"` 跟随页面。

```vega-lite
{
  "width": "container",
  "data": { "values": [
    { "品类": "文学", "销售额": 78 },
    { "品类": "社科", "销售额": 52 },
    { "品类": "童书", "销售额": 46 }
  ] },
  "mark": { "type": "bar", "cornerRadiusEnd": 3 },
  "encoding": {
    "y": { "field": "品类", "type": "nominal", "sort": "-x", "title": null },
    "x": { "field": "销售额", "type": "quantitative", "title": "万元" }
  }
}
```

一般的柱状、折线、饼图用 ECharts 更简单；需要按字段分组、分面、排序时再用 Vega-Lite。

## 10. 思维导图（Markmap）

内容就是普通的标题 + 列表，层级即分支。

```markmap
# Q4 计划

## 物流

- 华东仓扩容
- 拣货排班优化

## 会员

- 年卡续费提醒
- 生日书单
```

导图里的公式显示原文、代码不高亮；分支文字保持短。

## 11. Mermaid 通用规则（必读）

渲染失败绝大多数出在这里：

1. **节点文字有特殊字符就加双引号**：括号 `()（）`、方括号、花括号、冒号、斜杠、`#`、`;`、`|`、`<>` 等。`A["main.js（混淆，7.9 MB）"]` 可以，`A[main.js(混淆)]` 会报错。拿不准就都加引号。
2. **节点 id 用英文字母数字**，中文放在引号里的显示文字中。不要用 `end`、`graph`、`subgraph` 这类关键字做 id（`end` 会提前结束子图）。
3. **连线文字也加引号**：`a -- "是" --> b`。
4. 文字里要换行写 `<br>`，不要写 `\n`。
5. 一张图只表达一件事。超过约 30 个节点就拆成两张，或改用 Graphviz。
6. 不写 `%%{init: …}%%` 主题配置、不写 `style`/`classDef` 改颜色：ZeroMark 会统一配色，自己写的颜色在深色模式下可能看不清。
7. 特殊图型：雷达图写 `radar-beta`；桑基图（`sankey-beta`）节点名只能用英文；`xychart-beta` 的中文坐标标签要加引号。
