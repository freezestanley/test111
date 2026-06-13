# WEBGEN_POSTINSTALL_CHECKLIST.md

## 目标

用于安装或升级 `webgen-bundle` 之后的快速自检，确保 `/webgen` 可正常工作，且四分流依赖没有遗漏。

## 检查顺序

1. 安装器状态检查
2. skill 安装检查
3. agent 检查
4. runtime 文档检查
5. 路由规则检查
6. 冒烟测试

## 1. 安装器状态检查

在 OpenClaw 对话中执行：

```text
/webgen-install status
```

确认点：
- `webgen-install` 可调用
- `webgen` 已安装或已升级
- `webgen` agent 已存在
- workspace 路径正确

建议补充：

```text
/webgen-install doctor
```

确认点：
- 安装器能识别 bundle
- runtime 文件已部署
- 未出现关键缺失项

## 2. skill 安装检查

至少确认以下 skill 可用：

### 核心业务
- `webgen`
- `webgen-install`

### 默认 Web 主链
- `design-taste-frontend`
- `imagegen-frontend-web`
- `image-to-code`
- `full-output-enforcement`

### 条件触发
- `brandkit`
- `redesign-existing-projects`

### 移动端专用
- `imagegen-frontend-mobile`

若其中任一缺失，则 `/webgen` 路由能力不完整。

## 3. agent 检查

确认 `webgen` 常驻 agent 已创建，且 workspace 指向：

```text
~/.openclaw/agents/webgen-workspace
```

确认点：
- agent id 为 `webgen`
- agent 能接收 `/webgen` 转发请求
- agent workspace 已初始化

## 4. runtime 文档检查

确认以下文件存在于 runtime workspace：

- `AGENTS.md`
- `SKILLS.md`
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_CHANGELOG.md`
- `webgen-auto-delegation-setup.md`

如果这些文档缺失，说明 bundle 同步不完整。

## 5. 路由规则检查

确认 `/webgen` 已按以下优先级理解请求：

1. 品牌优先 → `brandkit`
2. 现有项目改版 → `redesign-existing-projects`
3. App / 原生 / 多屏移动端 → `imagegen-frontend-mobile`
4. 普通网页默认主链 → `design-taste-frontend` → `imagegen-frontend-web` → `image-to-code` → `full-output-enforcement`

建议人工用样例检查：

### 品牌样例
```text
/webgen 做一个高端护肤品牌官网，先定品牌调性和视觉体系
```

### 改版样例
```text
/webgen 在我现有 landing page 上改版，别重做，去掉 AI 味
```

### 移动端样例
```text
/webgen 做一个 iOS 记账 App 的 onboarding flow
```

### 普通网页样例
```text
/webgen 做一个 SaaS 官网首页，先给方案
```

## 6. 冒烟测试

最小冒烟测试：

```text
/webgen 做一个官网，先给方案
```

预期结果：
- 请求被转发到 `webgen` agent
- agent 开始做 Discovery / 方案收敛
- 没有要求在当前 agent 内直接写页面
- 不出现“runtime missing”类报错

## 异常判断

### 情况 A：`/webgen-install` 可用，但 `/webgen` 不工作
优先检查：
- `webgen` skill 是否安装
- `webgen` agent 是否存在
- 路由文档与 runtime 文件是否齐全

### 情况 B：`/webgen` 能转发，但分流不对
优先检查：
- `WEBGEN_ROUTING.md`
- `SKILLS.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `webgen/references/routing-contract.md`

### 情况 C：安装后文档缺失
优先检查：
- bundle `manifest.json` 的 `runtimeFiles`
- `agent-bootstrap/` 内是否包含对应文件

## 维护要求

- 每次新增 runtime 核心文档，都要补到本清单
- 每次改路由优先级，都要同步更新本清单中的检查项
- 每次发 bundle 新版本，建议先跑一遍本清单
