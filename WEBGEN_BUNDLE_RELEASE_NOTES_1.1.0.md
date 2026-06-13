# WEBGEN_BUNDLE_RELEASE_NOTES_1.1.0.md

## 版本

- `webgen-bundle` `1.1.0`

## 本轮重点更新

### 1. `/webgen` 路由体系正式固化
已补齐并同步：
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
- `WEBGEN_SKILL_FINAL_DRAFT.md`

已明确四分流优先级：
1. `brandkit`
2. `redesign-existing-projects`
3. `imagegen-frontend-mobile`
4. 默认 Web 主链

### 2. WebGen runtime 文档集扩充
runtime 已纳入更多关键文档：
- `SKILLS.md`
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_CHANGELOG.md`
- `WEBGEN_POSTINSTALL_CHECKLIST.md`
- `WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
- `WEBGEN_SKILL_FINAL_DRAFT.md`
- `WEBGEN_BUNDLE_PRERELEASE_CHECKLIST.md`

### 3. 安装后与发版前检查闭环补齐
新增：
- `WEBGEN_POSTINSTALL_CHECKLIST.md`
- `WEBGEN_BUNDLE_PRERELEASE_CHECKLIST.md`
- `webgen-install/references/postinstall-checklist.md`
- `webgen-install/references/prerelease-checklist.md`

### 4. `/webgen` skill 文案升级
已将 bundle 内真实：
- `webgen/SKILL.md`

从基础转发版升级为：
- 支持网页生成
- 支持改版
- 支持品牌优先
- 支持移动端 / App 界面
- 明确默认主链与边界

### 5. `webgen-install` 脚本与文档口径对齐
已对齐：
- `status-webgen.sh`
- `doctor-webgen.sh`
- `install-webgen.sh`
- `detect-bundle-root.sh`
- `webgen-install/SKILL.md`
- `doctor-checklist.md`
- `install-flow.md`
- `install-report.md`

### 6. 失败场景可见性增强
现在可明确识别：
- 缺 runtime 文件
- 缺已安装 skill
- 缺 `agent-bootstrap/`
- `manifest.json` 漏关键 runtime 条目

## 本轮修复点

### 修复 1：preservePaths 不再无脑创建空目录
`install-webgen.sh` 现在会：
- 确保创建 `projects`
- 对 `.git` / `tmp` / `memory/local` 仅保留，不无脑创建

### 修复 2：manifest 漏关键 route docs 时阻止安装
`install-webgen.sh` 现在会直接报错并退出。

### 修复 3：bundle 结构缺项报错更明确
`detect-bundle-root.sh` 现在会指出缺失的具体路径。

## 已验证场景

### 成功场景
- 隔离环境下完整安装演练通过
- `status` 输出符合预期
- `doctor` 输出符合预期

### 失败场景
- 删除 `WEBGEN_ROUTING.md`
- 删除已安装 `webgen` skill
- 删除 `agent-bootstrap/`
- 从 `manifest.json` 删除关键 runtime 文件条目

以上场景均已实际演练。

## 升级建议

适合将 bundle 版本从：
- `1.0.0`

提升到：
- `1.1.0`

原因：
- 已新增大量 runtime 文档
- 已新增安装与发版检查体系
- 已升级 `/webgen` 路由模型
- 已增强安装脚本与失败诊断能力
