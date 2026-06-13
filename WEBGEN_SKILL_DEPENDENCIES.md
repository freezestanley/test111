# WEBGEN_SKILL_DEPENDENCIES.md

## 目标

记录 `/webgen` 运行所依赖的核心 skill，供 runtime、安装包和后续排查时统一核对，避免安装或迁移时遗漏。

## 核心依赖 skill 清单

### /webgen 主业务 skill

- `webgen`
  - 作用：业务入口，将网页生成请求转发给 `webgen` 常驻 agent
- `webgen-install`
  - 作用：安装、升级、诊断 WebGen runtime

### Web 常用主链

- `design-taste-frontend`
  - 作用：收敛页面结构、视觉方向、信息层级与审美基准
- `imagegen-frontend-web`
  - 作用：为网页场景生成视觉参考与布局方向
- `image-to-code`
  - 作用：将确认后的页面视觉方案转成前端代码
- `full-output-enforcement`
  - 作用：做交付完整性校验与输出收口

### 条件触发 skill

- `brandkit`
  - 作用：品牌优先场景下先收敛视觉体系、调性与品牌语言
- `redesign-existing-projects`
  - 作用：在现有项目或已有页面上做改版与优化，而不是从零重做

### 移动端专用 skill

- `imagegen-frontend-mobile`
  - 作用：处理 App、原生感、多屏 flow、移动应用界面场景

## 推荐支持 skill

以下不是 `/webgen` 独占依赖，但建议环境中可用：

- `superpowers:using-superpowers`
- `superpowers:brainstorming`
- `superpowers:writing-plans`
- `superpowers:subagent-driven-development`
- `superpowers:verification-before-completion`
- `frontend-design`

## 最小可用集合

若只保证 `/webgen` 的核心分流与执行，建议最少确保以下 skill 已存在：

- `webgen`
- `webgen-install`
- `design-taste-frontend`
- `imagegen-frontend-web`
- `image-to-code`
- `full-output-enforcement`
- `brandkit`
- `redesign-existing-projects`
- `imagegen-frontend-mobile`

## 安装包同步要求

以下文件应随 bundle 一起分发，避免安装时遗漏：

- `AGENTS.md`
- `SKILLS.md`
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_CHANGELOG.md`
- `webgen-auto-delegation-setup.md`

## 维护要求

- 每次新增或替换 `/webgen` 调用链 skill 时，必须同步更新本文件
- 每次修改 bundle 打包范围时，必须同步检查 `manifest.json`
- 每次变更路由规则时，必须同时更新 `WEBGEN_ROUTING.md` 与本文件
- 每次 workspace 文档更新后，建议执行：`bash scripts/sync-webgen-bundle.sh --apply`
