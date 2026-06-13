# WEBGEN_ROUTING.md

## 目标

定义 `/webgen` 的实际分流判断规则，统一新建、改版、品牌优先和移动端优先四类入口。

## 路由优先级

按以下顺序判断：

1. 品牌型请求 → `brandkit`
2. 改版型请求 → `redesign-existing-projects`
3. 移动端请求 → `imagegen-frontend-mobile`
4. 默认网页请求 → Web 主链

> 说明：品牌语义是上位视觉约束；改版语义是工作模式约束；移动端语义是终端形态约束；其余默认进入普通 Web 生成链路。

## 触发词与语义

### A. 品牌型请求

命中下列任一关键词或强语义时，优先路由到 `brandkit`：

- 品牌
- 风格先行
- 视觉体系
- 调性
- logo
- 世界观
- 高级感
- 奢感
- 品牌感

### B. 改版型请求

未命中品牌型，但命中以下语义时，优先路由到 `redesign-existing-projects`：

- 改版
- 重构现有页面
- 优化这个项目
- 在原项目上改
- 别重做
- 现有页面太丑
- 太 AI

### C. 移动端请求

未命中品牌型和改版型，但命中以下语义时，优先路由到 `imagegen-frontend-mobile`：

- App
- iOS
- Android
- onboarding
- 原生
- 移动应用
- 多屏 flow

### D. 默认网页请求

未命中以上任何条件时，进入默认 Web 主链：

- `design-taste-frontend`
- `imagegen-frontend-web`
- `image-to-code`
- `full-output-enforcement`

## 建议伪代码

```text
function routeWebgenRequest(userRequest) {
  if (matchesBrandIntent(userRequest)) {
    return {
      route: "brandkit",
      mode: "brand-first"
    }
  }

  if (matchesRedesignIntent(userRequest)) {
    return {
      route: "redesign-existing-projects",
      mode: "existing-project"
    }
  }

  if (matchesMobileIntent(userRequest)) {
    return {
      route: "imagegen-frontend-mobile",
      mode: "mobile-app"
    }
  }

  return {
    route: "default-web-chain",
    chain: [
      "design-taste-frontend",
      "imagegen-frontend-web",
      "image-to-code",
      "full-output-enforcement"
    ]
  }
}
```

## 新建 / 改版 / 品牌 / App 四种分流

### 1. 新建项目

特征：
- 从零开始
- 没有现成页面要继承
- 目标通常是官网、活动页、展示页、登录页、营销页

默认动作：
- 先做 Discovery
- 再进入默认 Web 主链

### 2. 改版项目

特征：
- 已有项目、已有页面、已有结构
- 用户明确不希望重做
- 重点是升级视觉、结构、可用性或去 AI 味

默认动作：
- 优先进入 `redesign-existing-projects`
- 尽量保留原信息结构和已有资产

### 3. 品牌优先项目

特征：
- 用户先要品牌语言、世界观、审美方向
- 页面只是品牌落地的后续载体

默认动作：
- 优先进入 `brandkit`
- 品牌方向确认后，再衔接 Web 主链或改版链

### 4. App / 移动端项目

特征：
- 强调原生感、多屏流、多状态流程
- 目标是 iOS / Android / onboarding / 应用界面

默认动作：
- 优先进入 `imagegen-frontend-mobile`
- 后续根据输出继续做页面实现或界面落地

## 冲突处理规则

- 品牌词与改版词同时出现时，优先 `brandkit`
- 改版词与移动端词同时出现时，优先 `redesign-existing-projects`
- 若用户明确说“不要重做、在现有 App 项目上改”，先按改版模式处理，再在改版内采用移动端界面策略
- 若请求同时含官网与品牌语义，先走 `brandkit`，再进入默认 Web 主链

## full-output-enforcement 的位置

`full-output-enforcement` 不作为首个路由分支，而是作为：

- 输出完整性校验
- 交付内容收口
- 漏项检查
- 最终结果格式统一

建议在主要技能链末尾执行。
