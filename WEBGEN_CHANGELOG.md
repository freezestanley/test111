# WEBGEN_CHANGELOG.md

## 2026-06-13

### 本次更新

1. 新增 `/webgen` 四分流规则文档：
   - `WEBGEN_ROUTING.md`
2. 更新技能推荐规则：
   - `SKILLS.md`
3. 新增 skill 依赖清单：
   - `WEBGEN_SKILL_DEPENDENCIES.md`
4. 补充改动记录文件：
   - `WEBGEN_CHANGELOG.md`
5. 新增安装后自检清单：
   - `WEBGEN_POSTINSTALL_CHECKLIST.md`
6. 新增路由实现模板：
   - `WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
7. 新增更接近真实 `/webgen` skill 的最终文案：
   - `WEBGEN_SKILL_FINAL_DRAFT.md`
8. 新增 bundle 发布前检查清单：
   - `WEBGEN_BUNDLE_PRERELEASE_CHECKLIST.md`
9. 对齐 `webgen-install` 的 doctor/status 文档输出说明
10. 新增 `1.1.0` 发版说明并建议提升 bundle 版本号
11. 同步到安装包，避免安装时遗漏以上文件

### 路由规则结论

- 品牌型请求优先 `brandkit`
- 改版型请求优先 `redesign-existing-projects`
- 移动端请求优先 `imagegen-frontend-mobile`
- 其它普通网页默认走：
  - `design-taste-frontend`
  - `imagegen-frontend-web`
  - `image-to-code`
  - `full-output-enforcement`

### 本次改动目的

- 把 `/webgen` 的判断逻辑从口头建议固化成文档
- 把技能主链、条件触发链、移动端专用链整理成可维护规则
- 把依赖 skill 清单同步到 runtime 与 bundle，降低安装漏项风险
- 给后续 bundle 更新留出可追踪变更记录

### 后续维护要求

- 改动 `/webgen` 路由时，必须同步更新：
  - `SKILLS.md`
  - `WEBGEN_ROUTING.md`
  - `WEBGEN_SKILL_DEPENDENCIES.md`
  - `WEBGEN_CHANGELOG.md`
- 若 bundle 分发范围有变化，必须同步检查并更新 `manifest.json`
