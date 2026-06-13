# SKILLS.md - WebGen 技能目录

## 目标

定义 WebGen 在 OpenClaw 内默认使用的技能链、路由优先级、Readiness Gate 和交付约束。

## /webgen 主技能分层

### 常用主 skill

- `design-taste-frontend`
- `imagegen-frontend-web`
- `image-to-code`
- `full-output-enforcement`

### 条件触发 skill

- `brandkit`
- `redesign-existing-projects`

### 移动端专用 skill

- `imagegen-frontend-mobile`

## /webgen 路由推荐规则

### 默认原则

- 普通网页请求默认走 Web 主链
- 明确品牌优先时，先走 `brandkit`
- 明确是现有项目改版时，优先走 `redesign-existing-projects`
- 明确是 App / 原生 / 多屏移动端时，优先走 `imagegen-frontend-mobile`
- `full-output-enforcement` 默认作为最终交付校验层，而不是首个分流器

### 推荐优先级

1. `brandkit`
2. `redesign-existing-projects`
3. `imagegen-frontend-mobile`
4. 默认 Web 主链

### 默认 Web 主链

普通网页、营销页、官网、登录页、活动页、展示页默认走：

1. `design-taste-frontend`
2. `imagegen-frontend-web`
3. `image-to-code`
4. `full-output-enforcement`

## 流程技能

- `superpowers:using-superpowers`
  - 每次任务开始前先检查技能是否适用
- `superpowers:brainstorming`
  - 用于需求澄清、页面目标确认、问题拆解
- `superpowers:writing-plans`
  - 用于将确认后的方案转成实施计划
- `superpowers:subagent-driven-development`
  - 用于在当前 session 内按计划分批执行任务
- `superpowers:verification-before-completion`
  - 在声称完成前强制校验

## Readiness Gate

在以下条件满足前，不允许进入最终实现：

- `DISCOVERY.md` 已确认页面目标、结构和风格
- `ASSETS.md` 已确认 logo、图片、品牌素材和占位策略
- `API.md` 已确认接口、鉴权、返回结构和代理方式
- `.webgen/config.json` 已确认预览方式、端口、代理与依赖命令
- 重要功能的复用/自定义实现决策已确认
- 已确认 `PC / Pad / H5` 的适配目标和断点策略
- 已确认触控、横竖屏、核心内容降级与 hover 替代策略

## 单页面约束

- 默认输出必须是单页面项目
- 默认输出必须是 JavaScript 项目
- 页面入口、模块引用和配置文件默认都必须使用 `.js`
- 默认不引入多页面路由
- 更多功能优先在单页面内解决
- 默认适配目标至少覆盖 `PC / Pad / H5`

## 复用优先规则

- 先评估是否已有成熟开源工具、库或组件可复用
- 组件库优先评估 `Web Awesome`
- 简单浏览器请求优先评估全局 Axios
- 只有在复用成本高于收益时，才自定义实现

## 默认 CDN 资源

- Axios
- Tailwind CSS
- Lucide
- Web Awesome

以上资源默认应在模板和实现阶段被优先考虑。
