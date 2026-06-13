# WEBGEN_BUNDLE_PRERELEASE_CHECKLIST.md

## 目标

用于 `webgen-bundle` 打包发布前的最后一轮核对，确保安装包结构、运行时文档、路由规则、依赖清单和安装说明都已同步完整。

## 发布前检查顺序

1. 结构检查
2. runtime 文件检查
3. skill 文档检查
4. 安装说明检查
5. manifest 检查
6. 安装后自检材料检查
7. 路由材料检查
8. 变更记录检查
9. 最终冒烟检查

## 1. 结构检查

确认 bundle 内至少存在：

- `manifest.json`
- `README.md`
- `agent-bootstrap/`
- `webgen/`
- `webgen-install/`

## 2. runtime 文件检查

确认 `agent-bootstrap/` 内存在：

- `AGENTS.md`
- `SOUL.md`
- `IDENTITY.md`
- `USER.md`
- `MEMORY.md`
- `SKILLS.md`
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_CHANGELOG.md`
- `WEBGEN_POSTINSTALL_CHECKLIST.md`
- `WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
- `WEBGEN_SKILL_FINAL_DRAFT.md`
- `webgen-auto-delegation-setup.md`

## 3. skill 文档检查

确认以下文件存在且内容已更新：

- `webgen/SKILL.md`
- `webgen/references/routing-contract.md`
- `webgen/references/route-implementation-template.md`
- `webgen/references/webgen-skill-final-draft.md`
- `webgen-install/SKILL.md`

## 4. 安装说明检查

确认以下文件存在且引用关系正确：

- `README.md`
- `webgen-install/references/install-flow.md`
- `webgen-install/references/doctor-checklist.md`
- `webgen-install/references/overwrite-policy.md`
- `webgen-install/references/postinstall-checklist.md`
- `webgen-install/templates/install-report.md`

## 5. manifest 检查

确认 `manifest.json` 中：

- `runtimeFiles` 包含所有关键 runtime 文档
- `runtimeDirs` 至少包含 `templates` 与 `scripts`
- `preservePaths` 包含 `projects`
- `verification` 中仍包含：
  - `/webgen-install status`
  - `/webgen-install doctor`
  - `/webgen 做一个官网，先给方案`

## 6. 安装后自检材料检查

确认以下文档已同步：

- `agent-bootstrap/WEBGEN_POSTINSTALL_CHECKLIST.md`
- `webgen-install/references/postinstall-checklist.md`

## 7. 路由材料检查

确认以下文档已同步：

- `agent-bootstrap/WEBGEN_ROUTING.md`
- `agent-bootstrap/WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
- `agent-bootstrap/WEBGEN_SKILL_DEPENDENCIES.md`
- `agent-bootstrap/WEBGEN_SKILL_FINAL_DRAFT.md`
- `webgen/references/route-implementation-template.md`
- `webgen/SKILL.md`

## 8. 变更记录检查

确认以下文件反映了当前版本的改动：

- `agent-bootstrap/WEBGEN_CHANGELOG.md`
- 如 workspace 同步维护，则检查 `WEBGEN_CHANGELOG.md`

## 9. 最终冒烟检查

建议在发布前至少执行一轮：

```text
/webgen-install status
/webgen-install doctor
/webgen 做一个官网，先给方案
```

预期：
- `status` 能说明 bundle、skill、agent、workspace 与 runtime 文件状态
- `doctor` 能说明 bundle 完整性、关键文件、覆盖与保留范围
- `/webgen` 能按四分流规则进入 `webgen` agent

## 发布阻断条件

若出现以下任一情况，不建议发布：

- `manifest.json` 未纳入新增 runtime 文档
- `agent-bootstrap/` 缺关键文件
- `webgen/SKILL.md` 仍是旧版简单转发文案
- `doctor-checklist.md` 未反映当前 runtime 文件集合
- `README.md` 未反映新增参考文档
- `WEBGEN_CHANGELOG.md` 未记录本轮更新

## 维护要求

- 每次新增 bundle 内关键文档，都补到本清单
- 每次发布前跑一遍本清单
- 每次调路由或安装策略，先改文档再发包
