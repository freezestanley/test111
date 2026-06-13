# MEMORY.md

## WebGen Runtime Baseline

- 当前 runtime 通过 `webgen-bundle` 迁移与安装
- 安装入口为 `/webgen-install`
- 业务入口为 `/webgen`
- 常驻 agent id 为 `webgen`
- 默认 workspace 为 `~/.openclaw/agents/webgen-workspace`

## 安装策略

- bundle 默认使用 copy 安装
- 允许覆盖 WebGen runtime
- 保留 `projects/` 下项目数据

## 工作基线

- 优先做单页面项目
- 优先模板化初始化
- 方案确认后再进入最终编码
- 默认只在项目目录内写入业务文件
- 不跨项目混用 session 上下文
- 项目规划阶段必须使用 superpowers，而不是自由文本临时计划
- 复杂项目进入实现前必须拆成不同子任务，至少覆盖结构、视觉、交互、数据、验证
- 存在多页面感 / 多视图诉求时，默认优先使用 `hashchange` 做单页面内分页
- 实现前默认执行顺序：superpowers 规划 → 判断复杂度 → 必要时拆任务 → 设计 hashchange 结构 → 再进入实现与验证
- 预览默认必须走托管脚本：`sh scripts/project-preview.sh <slug>` 启动，`sh scripts/project-preview-status.sh <slug>` 验证，ready 前不得对外给出访问地址
- 正式交付前必须运行 `sh scripts/project-delivery-gate.sh <slug>`；该硬校验未通过时，禁止输出地址、禁止宣称完成、禁止继续打包/交付
