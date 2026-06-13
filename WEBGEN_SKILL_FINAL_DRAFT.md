# WEBGEN_SKILL_FINAL_DRAFT.md

```yaml
---
name: webgen
description: Use when routing a website generation, redesign, brand-first, or mobile App interface request to the dedicated webgen agent.
user-invocable: true
---
```

# WebGen

## Overview

`/webgen` 是 WebGen 的业务入口。

它不在当前 agent 内直接写页面，而是把网页生成、网页改版、品牌优先网页、移动端界面请求转发给专属常驻 `webgen` agent 处理。

## Command Contract

```text
/webgen <request>
```

示例：

```text
/webgen 做一个 SaaS 官网，先给方案
/webgen 在我现有 landing page 上改版，别重做
/webgen 做一个高端护肤品牌官网，先定调性
/webgen 做一个 iOS 记账 App 的 onboarding flow
```

## Routing Intent

`/webgen` 默认按以下优先级理解请求：

1. 品牌优先 → `brandkit`
2. 现有项目改版 → `redesign-existing-projects`
3. App / 原生 / 多屏移动端 → `imagegen-frontend-mobile`
4. 其它普通网页 → 默认 Web 主链

默认 Web 主链为：

1. `design-taste-frontend`
2. `imagegen-frontend-web`
3. `image-to-code`
4. `full-output-enforcement`

## Behavior

1. 读取 `/webgen` 后面的用户请求
2. 如果请求为空，要求用户补充页面需求
3. 将请求转发给 `webgen` agent
4. 由 `webgen` runtime 按四分流规则决定后续技能链
5. 如果 runtime 不可用，提示用户运行 `/webgen-install`

## Forward Wrapper

建议转发格式：

```text
[WEBGEN_REQUEST]
mode: new|resume
source: slash:/webgen
route: <resolved route or auto>
payload: <user request>
[/WEBGEN_REQUEST]
```

## Empty Input Behavior

如果用户只输入 `/webgen`，没有补充需求，应回复：

```text
请告诉我你要做什么网页、改版还是 App 界面，我再帮你走对应链路。
```

## Boundaries

- 不在当前 agent 内直接实现页面
- 不在这里执行安装动作
- 不绕过 `webgen` 常驻 agent
- 不把品牌、改版、移动端请求粗暴并入同一默认链

## Runtime References

实现与维护时，参考以下文档：

- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
- `webgen/references/routing-contract.md`
```
