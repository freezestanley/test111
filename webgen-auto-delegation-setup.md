# webgen-auto-delegation-setup.md

## 目标

为 WebGen 提供统一的业务入口与安装入口：
- `/webgen`：业务路由入口
- `/webgen-install`：安装与升级入口

## 路由模型

### `/webgen`
负责把网页生成请求路由到 `webgen` agent。

默认采用四分流判断：
- 品牌优先 → `brandkit`
- 现有项目改版 → `redesign-existing-projects`
- App / 原生 / 多屏移动端 → `imagegen-frontend-mobile`
- 普通网页默认主链 → `design-taste-frontend` → `imagegen-frontend-web` → `image-to-code` → `full-output-enforcement`

具体触发词、冲突规则和伪代码见：
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`

### `/webgen-install`
负责从 `webgen-bundle` 安装或升级：
- `webgen`
- `webgen-install`
- `webgen` agent
- runtime workspace 文件

## bundle 安装模型

1. 解压 `webgen-bundle.zip`
2. 安装 `webgen-install`
3. 运行 `/webgen-install`
4. 安装器完成剩余部署

## 覆盖策略

- 允许覆盖 WebGen runtime
- 保留 `projects/` 数据
- 不清空非 WebGen 相关内容
