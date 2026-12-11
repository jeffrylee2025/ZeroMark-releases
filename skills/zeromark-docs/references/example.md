# 订单系统技术方案

#架构 #订单 #技术方案

## 一. 核心结论

订单系统拆成三层，下单链路全部走异步队列；上线后峰值下单延迟预计从 1.8 秒降到 0.4 秒。

- 方案要点
  - 分层解耦：展示、业务、存储各自演进；价值：改动不互相牵连
  - 异步下单：写队列再落库；价值：峰值不丢单
  - 双人复核：大额退款第二人确认；价值：降低资损风险

| 指标 | 现状 | 目标 | 变化 |
| --- | --- | --- | --- |
| 下单延迟（秒） | 1.8 | 0.4 | −78% |
| 峰值吞吐（单/秒） | 120 | 600 | +400% |
| 丢单率 | 0.3% | 0 | −0.3 pt |

结论：异步化是延迟和吞吐改善的主要来源。

## 二. 总体架构

系统分三层，下单请求先进消息队列，再由订单服务消费落库。

- 展示层：小程序、网页商城、运营后台；统一走网关
- 业务层：订单服务、库存服务、支付回调；无状态，可横向扩容
- 存储层：MySQL、Redis、对象存储；主从部署
- 外部：支付渠道、快递接口

### 1. 部署与调用关系

```mermaid
flowchart TB
  subgraph client["客户端"]
    direction LR
    mini["小程序"]
    web["网页商城"]
    admin["运营后台"]
  end

  subgraph backend["后端服务"]
    direction LR
    gw["网关<br>鉴权、限流"] --> order["订单服务<br>消费队列、落库"]
    order --> stock["库存服务<br>扣减、回补"]
    pay["支付回调<br>验签、幂等"] --> order
  end

  subgraph data["数据层"]
    direction LR
    mq[("消息队列")]
    db[("MySQL 主从")]
    cache[("Redis 缓存")]
  end

  mini --> gw
  web --> gw
  admin --> gw
  gw -- "写入下单消息" --> mq
  mq -- "消费" --> order
  order --> db
  stock --> cache
```

### 2. 下单时序

```mermaid
sequenceDiagram
  autonumber
  participant U as 用户
  participant G as 网关
  participant Q as 队列
  participant O as 订单服务
  U->>G: 提交订单
  G->>Q: 写入消息
  G-->>U: 受理成功（订单号）
  Q->>O: 投递消息
  alt 库存充足
    O-->>U: 推送「下单成功」
  else 库存不足
    O-->>U: 推送「库存不足」
  end
```

## 三. 数据与进度

7 月到 9 月峰值逐月上升，需要在 11 月大促前完成扩容。

```echarts
{
  "tooltip": { "trigger": "axis" },
  "legend": { "data": ["峰值吞吐", "目标"] },
  "xAxis": { "type": "category", "data": ["7月", "8月", "9月", "10月"] },
  "yAxis": { "type": "value", "name": "单/秒" },
  "series": [
    { "name": "峰值吞吐", "type": "bar", "data": [110, 140, 180, 260] },
    { "name": "目标", "type": "line", "data": [300, 300, 600, 600] }
  ]
}
```

```mermaid
gantt
  title 上线计划
  dateFormat YYYY-MM-DD
  section 开发
  队列接入      :a1, 2026-10-01, 15d
  订单服务改造  :after a1, 20d
  section 上线
  灰度发布      :2026-11-05, 7d
```

## 四. 风险与保障

三项保障机制，覆盖数据一致、资金安全和事后审计。

### 三个保障机制

#### 每日对账

财务系统和订单系统每天凌晨比对一次，差异超过 0.1% 自动告警。

#### 双人复核

单笔超过 5 万元的退款需要第二人确认。

#### 月度审计

每月抽查 5% 的订单，结果在月会上通报。

> [!warning] 注意
> 灰度期间队列积压超过 1 万条时，网关自动回退到同步下单。

- [x] 压测环境准备
- [ ] 灰度开关接入
- [ ] 对账脚本上线
