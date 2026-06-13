# WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md

## 目标

把 `/webgen` 的四分流规则整理成可直接实现的路由模板，便于后续落成 skill 规则、路由器文案或程序判断逻辑。

## 实现目标

输入：
- 用户 `/webgen` 后面的自然语言请求

输出：
- 路由目标
- 路由模式
- 建议技能链
- 是否需要先澄清

## 路由优先级

```text
brandkit
> redesign-existing-projects
> imagegen-frontend-mobile
> default-web-chain
```

## 标准输出结构

建议路由器输出统一结构：

```json
{
  "route": "brandkit | redesign-existing-projects | imagegen-frontend-mobile | default-web-chain",
  "mode": "brand-first | existing-project | mobile-app | new-web",
  "confidence": "high | medium | low",
  "matchedSignals": ["..."],
  "needsClarification": false,
  "chain": ["..."]
}
```

## 关键词信号表

### 品牌型信号

```text
品牌
风格先行
视觉体系
调性
logo
世界观
高级感
奢感
品牌感
```

### 改版型信号

```text
改版
重构现有页面
优化这个项目
在原项目上改
别重做
现有页面太丑
太 AI
```

### 移动端信号

```text
App
iOS
Android
onboarding
原生
移动应用
多屏 flow
```

## 判定模板

### Step 1：空请求判断

若 `/webgen` 后没有有效内容：

```json
{
  "needsClarification": true,
  "clarifyPrompt": "请告诉我你要做什么网页、App 或改版需求。"
}
```

### Step 2：品牌优先判断

若命中品牌型强信号：

```json
{
  "route": "brandkit",
  "mode": "brand-first",
  "confidence": "high",
  "matchedSignals": ["品牌", "调性"],
  "needsClarification": false,
  "chain": ["brandkit", "design-taste-frontend", "imagegen-frontend-web", "image-to-code", "full-output-enforcement"]
}
```

### Step 3：改版判断

若未命中品牌，但命中改版信号：

```json
{
  "route": "redesign-existing-projects",
  "mode": "existing-project",
  "confidence": "high",
  "matchedSignals": ["改版", "别重做"],
  "needsClarification": false,
  "chain": ["redesign-existing-projects", "image-to-code", "full-output-enforcement"]
}
```

### Step 4：移动端判断

若未命中品牌和改版，但命中移动端信号：

```json
{
  "route": "imagegen-frontend-mobile",
  "mode": "mobile-app",
  "confidence": "high",
  "matchedSignals": ["iOS", "onboarding"],
  "needsClarification": false,
  "chain": ["imagegen-frontend-mobile", "image-to-code", "full-output-enforcement"]
}
```

### Step 5：默认网页判断

未命中以上三类时：

```json
{
  "route": "default-web-chain",
  "mode": "new-web",
  "confidence": "medium",
  "matchedSignals": [],
  "needsClarification": false,
  "chain": ["design-taste-frontend", "imagegen-frontend-web", "image-to-code", "full-output-enforcement"]
}
```

## 冲突处理模板

### 品牌 + 改版

```text
优先 route = brandkit
reason = 品牌语义是上位视觉约束
```

### 改版 + 移动端

```text
优先 route = redesign-existing-projects
reason = 用户已明确要求在现有项目上改，不应先按新移动端项目处理
```

### 品牌 + 普通官网

```text
优先 route = brandkit
then chain into default-web-chain after brand direction is confirmed
```

## 建议伪代码

```text
function routeWebgenRequest(request) {
  const normalized = normalize(request)

  if (!normalized) {
    return askForClarification()
  }

  const brandSignals = matchBrandSignals(normalized)
  if (brandSignals.length > 0) {
    return {
      route: 'brandkit',
      mode: 'brand-first',
      confidence: 'high',
      matchedSignals: brandSignals,
      needsClarification: false,
      chain: [
        'brandkit',
        'design-taste-frontend',
        'imagegen-frontend-web',
        'image-to-code',
        'full-output-enforcement'
      ]
    }
  }

  const redesignSignals = matchRedesignSignals(normalized)
  if (redesignSignals.length > 0) {
    return {
      route: 'redesign-existing-projects',
      mode: 'existing-project',
      confidence: 'high',
      matchedSignals: redesignSignals,
      needsClarification: false,
      chain: [
        'redesign-existing-projects',
        'image-to-code',
        'full-output-enforcement'
      ]
    }
  }

  const mobileSignals = matchMobileSignals(normalized)
  if (mobileSignals.length > 0) {
    return {
      route: 'imagegen-frontend-mobile',
      mode: 'mobile-app',
      confidence: 'high',
      matchedSignals: mobileSignals,
      needsClarification: false,
      chain: [
        'imagegen-frontend-mobile',
        'image-to-code',
        'full-output-enforcement'
      ]
    }
  }

  return {
    route: 'default-web-chain',
    mode: 'new-web',
    confidence: 'medium',
    matchedSignals: [],
    needsClarification: false,
    chain: [
      'design-taste-frontend',
      'imagegen-frontend-web',
      'image-to-code',
      'full-output-enforcement'
    ]
  }
}
```

## 路由器文案模板

### 空请求

```text
请告诉我你要做什么网页、改版还是 App 界面，我再帮你走对应链路。
```

### 正常转发包装

```text
[WEBGEN_REQUEST]
mode: new|resume
source: slash:/webgen
route: <resolved route>
payload: <user request>
[/WEBGEN_REQUEST]
```

## 维护要求

- 增减触发词时，同时更新本文件和 `WEBGEN_ROUTING.md`
- 替换主 skill 链时，同时更新本文件和 `WEBGEN_SKILL_DEPENDENCIES.md`
- 若将来引入更细分路由器，保留本文件作为基线模板
