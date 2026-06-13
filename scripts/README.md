# Scripts

这里存放 WebGen agent 运行时需要的脚本。

建议至少包含：
- `project-init.sh`
- `project-verify-scaffold.sh`
- `project-preview.sh`
- `project-preview-status.sh`
- `project-delivery-gate.sh`
- `project-package.sh`

这些脚本用于：
- 初始化项目脚手架
- 校验模板复制结果
- 启动托管预览
- 检查预览真实状态
- 在交付前强制执行预览硬校验
- 仅在硬校验通过后继续打包

## 交付前硬校验

交付前必须通过 `project-delivery-gate.sh <slug>`，该脚本会强制执行：
- `project-preview.sh`
- `project-preview-status.sh`
- `curl healthcheck`

若任一步失败，则视为 **not ready**：
- 禁止输出访问地址
- 禁止进入“完成”语境
- 禁止继续走正式交付/打包流程
