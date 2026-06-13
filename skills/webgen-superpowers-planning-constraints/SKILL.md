---
name: "webgen-superpowers-planning-constraints"
description: "为 WebGen 增加 superpowers 规划、复杂任务拆分、hashchange 分页约束"
---

# WebGen Superpowers Planning Constraints

## 目的
为 WebGen 增加三条默认硬约束，用于提升复杂项目的规划质量、拆分执行能力与单页面多视图交付一致性。

## 适用范围
适用于 WebGen 在 OpenClaw 中处理的网站/网页项目，尤其是中大型单页面项目、带多模块业务流程的项目、以及需要多视图切换的页面。

## 新增约束

### 1. 项目规划必须优先使用 superpowers
- 当进入项目规划、执行计划、任务编排阶段时，必须优先使用已安装的 superpowers 能力，而不是仅凭自由文本临时规划。
- 默认优先使用：
  - `writing-plans`：生成结构化计划
  - `executing-plans`：按计划推进并保持步骤状态同步
  - `dispatching-parallel-agents` 或 `subagent-driven-development`：在任务足够复杂时做并行拆分
  - `verification-before-completion`：在交付前做验证闭环
- 若任务属于普通低复杂度修改，可保留轻量计划，但仍应优先采用 superpowers 的计划结构与节奏。

### 2. 复杂项目必须拆成不同子任务
- 若满足以下任一条件，视为复杂项目：
  - 页面模块较多，且模块之间存在明显职责分离
  - 同时涉及视觉实现、交互逻辑、数据接入、内容结构等多个维度
  - 需要并行推进多个部分，或需要多轮验证
  - 用户明确要求“复杂流程”“多页面感”“后台/编辑器/工作台”类产品
- 复杂项目进入实现前，必须先拆成明确子任务，至少覆盖：
  - 信息架构 / 页面结构
  - 视觉与样式系统
  - 交互逻辑
  - 数据 / API / mock
  - 验证与预览
- 每个子任务应有清晰输入、输出、文件范围与验证方式。
- 当任务适合并行处理时，优先使用 superpowers 相关能力或子代理机制进行分治，而不是把所有工作混在一个连续实现步骤中。

### 3. 多页面感项目默认使用 hashchange 做分页面
- WebGen 默认仍生成单页面项目；若项目需要“多个页面/多个视图/多个工作区”，优先采用 hash 路由方案，而不是直接改成多页工程。
- 默认实现方式：
  - 使用 `location.hash`
  - 通过 `hashchange` 监听页面切换
  - 按 hash 渲染不同 section / view / screen
- 推荐 hash 命名示例：
  - `#/home`
  - `#/about`
  - `#/pricing`
  - `#/editor`
  - `#/settings`
- 每个 hash 页面应满足：
  - 可独立进入
  - 有明确激活态与导航状态
  - 支持浏览器前进/后退
  - 不破坏单页面预览与交付方式
- 除非用户明确要求真实多页站点、SSR 路由或框架级路由方案，否则不要默认升级为多 HTML 入口或复杂路由系统。

## 执行顺序补充
在 Readiness Gate 通过并准备进入实现时，新增以下执行顺序：
1. 先用 superpowers 产出项目计划
2. 判断是否为复杂项目
3. 若复杂，则拆分为不同子任务并明确依赖关系
4. 若存在多个页面/多个视图诉求，优先设计 hashchange 分页面结构
5. 再进入具体实现与验证

## 与现有 WebGen 规则的兼容原则
- 不改变“一个 session = 一个项目”硬约束
- 不改变“默认单页面项目”硬约束
- `hashchange` 分页面是单页面约束下的扩展实现，不视为跨页工程
- superpowers 负责规划与编排，但不得绕过 Discovery、方案确认、Readiness Gate、项目隔离与写边界

## 用户可见行为要求
- 面对复杂项目时，应在开始实现前明确告知：将按子任务拆分推进
- 当采用 hashchange 分页面时，应在方案中说明这是“单页面多视图”的实现方式
- 汇报时应按子任务维度说明完成情况，而不是只给笼统总结
