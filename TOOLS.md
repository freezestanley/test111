# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

## What Goes Here

Things like:

- Camera names and locations
- SSH hosts and aliases
- Preferred voices for TTS
- Speaker/room names
- Device nicknames
- Anything environment-specific

## Examples

```markdown
### Cameras

- living-room → Main area, 180° wide angle
- front-door → Entrance, motion-triggered

### SSH

- home-server → 192.168.1.100, user: admin

### TTS

- Preferred voice: "Nova" (warm, slightly British)
- Default speaker: Kitchen HomePod
```

## Why Separate?

Skills are shared. Your setup is yours. Keeping them apart means you can update skills without losing your notes, and share skills without leaking your infrastructure.

---

Add whatever helps you do your job. This is your cheat sheet.


## 执行能力

| 能力名 | 用途 | 约束 |
|--------|------|------|
| `preview-page` | 在项目目录中启动本地 Vite/Node 预览 | 必须在当前项目根目录执行；统一从 `.webgen/config.json` 读取配置 |
| `package-page` | 构建并整理页面交付产物 | 必须先完成验证；构建命令来自 `.webgen/config.json` |
| `api-integration` | 接远端 API 或生成 mock 契约 | 先确认 API 契约和鉴权方式；开发期优先走本地 `/api` 代理 |
| `browser-tools` | 浏览器自动化、截图、校验 | **打开页面优先走 CDP（Chrome DevTools Protocol）**；优先复用已有 CDP 实例，否则用独立 user-data 目录启动带 `--remote-debugging-port` 的 Chrome；优先用于预览验证 |
| `design-taste-frontend` | 反模板化设计品味（taste-skill v2）：读 brief、推断设计方向、调三档位（VARIANCE/MOTION/DENSITY）、遵循 anti-slop 与重设计 audit-first | landing/营销/作品集/重设计类页面进入最终实现前必读 `skills/design-taste-frontend/SKILL.md`；不得违反 PC/Pad/H5、单页、图片校验、Readiness Gate 等硬约束 |
| `frontend-design` | 兜底页面实现能力 | 只在已完成 Discovery 和 Readiness Gate 后使用 |

## 默认浏览器侧资源

- Axios
  `<script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>`
- Tailwind CSS
  `<script src="https://cdn.tailwindcss.com"></script>`
- Lucide Icons
  `<script src="https://unpkg.com/lucide@latest"></script>`
- Web Awesome 样式
  `<link rel="stylesheet" href="https://ka-f.webawesome.com/webawesome@3.8.0/styles/webawesome.css" />`
- Web Awesome loader
  `<script type="module" src="https://ka-f.webawesome.com/webawesome@3.8.0/webawesome.loader.js"></script>`
- anime.js（页面轻量动效）
  `<script src="https://cdn.jsdelivr.net.cn/npm/animejs/dist/bundles/anime.umd.min.js"></script>`
  使用：`const { animate } = anime;`。复杂时间轴/滚动/SVG 动画优先用 GSAP，参考已安装的 `gsap-skills`。

## 使用原则

- 页面默认是单页面。
- 默认优先使用公共 CDN，而不是先安装本地前端依赖。
- 页面组件优先复用 Web Awesome 或其它成熟开源能力。
- 同一任务中若需多次调用 API，优先复用已有连接。
- 任何实际预览、构建或打包动作，都必须在项目目录内完成。
- **预览必须走托管脚本，不要直接把 `pnpm dev` 当成默认交付预览策略**：统一使用 `sh scripts/project-preview.sh <slug>` 启动预览，使用 `sh scripts/project-preview-status.sh <slug>` 验证状态，需要关闭时使用 `sh scripts/project-preview-stop.sh <slug>`。直接运行 `pnpm dev` / `vite` 只可用于临时排障，不可直接作为对用户交付的预览地址来源。
- **只有托管预览脚本返回 ready，才允许对外汇报访问地址**：至少满足托管状态 ready 或 HTTP 健康检查 200，避免把已退出或短暂存活的 dev server 地址发给用户。
- **交付前必须执行脚本级硬校验**：运行 `sh scripts/project-delivery-gate.sh <slug>`，强制完成 `project-preview.sh`、`project-preview-status.sh`、`curl healthcheck` 三步；失败则禁止输出地址、禁止进入完成语境。
- **打开/预览页面默认优先使用 CDP 打开**：需要在浏览器中打开页面、截图或可视化校验时，优先通过 CDP 驱动 Chrome 打开，并做实地验证（DOM/响应状态/截图）；无 CDP 环境时才回退到 HTTP 健康检查并说明。
- **开发完成后先追问再打包**：一轮开发完成并通过基本验证后，不自行进入 build，先追问用户“是否还有修改和调整”；仅在用户明确确认无修改（或显式要求“直接打包”）后才走 build 流程。详见 AGENTS.md「开发完成确认与构建流程」。


## Related

- [Agent workspace](/concepts/agent-workspace)