# WEBGEN_BUNDLE_SYNC.md

## 目标

让当前 workspace 里的 WebGen 运行时文档，尽量以脚本方式同步到：

- `/Users/za-stanlexu/Desktop/openclaw/webgen-bundle`

从而减少手工复制遗漏。

## 推荐原则

### 1. 以 workspace 为主源
建议把这些文件视为主源：
- `AGENTS.md`
- `SKILLS.md`
- `WEBGEN_ROUTING.md`
- `WEBGEN_SKILL_DEPENDENCIES.md`
- `WEBGEN_CHANGELOG.md`
- `WEBGEN_POSTINSTALL_CHECKLIST.md`
- `WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md`
- `WEBGEN_SKILL_FINAL_DRAFT.md`
- `WEBGEN_BUNDLE_PRERELEASE_CHECKLIST.md`
- `WEBGEN_BUNDLE_RELEASE_NOTES_1.1.0.md`
- `webgen-auto-delegation-setup.md`
- `scripts/`
- `templates/`

### 2. 让 bundle 作为分发产物
即：
- 平时主要改 workspace
- 发布前把 workspace 同步进 bundle
- bundle 内个别安装器 / skill 参考文件再单独检查

## 已提供的同步脚本

```bash
scripts/sync-webgen-bundle.sh
```

### 默认同步目标
- workspace → `agent-bootstrap/`
- workspace `scripts/` → bundle `agent-bootstrap/scripts/`
- workspace `templates/` → bundle `agent-bootstrap/templates/`

### 用法

#### 先看 dry-run
```bash
bash scripts/sync-webgen-bundle.sh --dry-run
```

#### 真正执行
```bash
bash scripts/sync-webgen-bundle.sh --apply
```

#### 指定 bundle 路径
```bash
bash scripts/sync-webgen-bundle.sh --bundle /path/to/webgen-bundle --apply
```

## 自动同步的推荐做法

### 方案 A：每次改完手动跑一次脚本
优点：
- 最稳
- 可控
- 不容易误覆盖

### 方案 B：配合 git hook
当前 workspace 已接入：
- `.git/hooks/post-commit`

每次提交后会自动执行：
```bash
bash scripts/sync-webgen-bundle.sh --apply
bash scripts/check-webgen-bundle.sh
```

日志文件：
```text
.git/hooks/post-commit-webgen-bundle-sync.log
```

### 方案 C：配合定时器
如果你希望定时同步，可用：
- cron
- launchd

定时执行：
```bash
bash /Users/za-stanlexu/.openclaw/agents/webgen-workspace/scripts/sync-webgen-bundle.sh --apply
```

## 当前限制

以下 bundle 文件目前仍建议人工复核：
- `webgen/SKILL.md`
- `webgen/references/*`
- `webgen-install/SKILL.md`
- `webgen-install/references/*`

原因：
- 它们不完全等于 workspace 里的某个单文件
- 有些是 bundle 侧专用文案
- 有些是模板化/摘要化后的结果

## 最佳实践

建议形成这个节奏：

1. 在 workspace 改文档 / 规则
2. 跑：
   ```bash
   bash scripts/sync-webgen-bundle.sh --apply
   ```
3. 跑发布前检查清单
4. 必要时再检查 `webgen` / `webgen-install` 的 bundle 侧专用文件
5. 最后打包 zip
