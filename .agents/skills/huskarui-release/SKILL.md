---
name: huskarui-release
description: 发布 HuskarUI 的 GitHub 版本，包括版本号核对、更新日志、新增组件的 Gallery 示例截图、标签及 Release 发布。适用于 HuskarUI 仓库的发布和发行说明补充。
---

# HuskarUI 版本发布

在 HuskarUI 仓库根目录执行，遵循仓库的 AGENTS.md。使用用户指定的标签（如 `v0.7.1.0-beta`）与仓库现有的发布惯例。

## 发布准备

- 检查 Git 工作区、远程分支、已有标签和 Release，确认本次发布的准确提交。若本地与远程不同步，根据提交内容和发布意图确定目标；保留无关的工作区改动。
- 核对根 CMakeLists.txt 的四段版本号与目标标签，并检查目标提交的 CI 构建结果。需要更新版本或提交发布准备文件时，先确认这些文件确实属于本次发布。
- 对比上一个发行标签与目标提交，整理中文更新日志。优先参考并完善 `changelogs/<tag>.md`，保持既有格式，并附 GitHub 完整变更对比链接。

## 新增组件截图

当 `HUSKARUI_VERSION_PATCH` 增加时，对比前后标签（未发布时对比目标提交）的 `src/imports/`，识别新增的公开组件。其他版本若确实新增组件，同样附截图。

- 每个新增组件选取其 `gallery/ui/Examples/` 中具有代表性的实际示例，必要时借助仓库的 `huskarui` 技能查询组件元数据。
- 使用仓库的 `.agents/skills/qmlpreviewer/SKILL.md` 及匹配项目构建版本的 Qt 运行时截图。可将同一组件的多个典型用法组成一张预览图。检查内容完整、文字清晰、无裁切。若 Windows 无头渲染缺少字体，改用桌面 Qt 后端。
- 每个组件以 `<Component>.png` 命名，保留实际渲染的图片供发布使用。

## GitHub Release

- 用户要求发布时，使用 GitHub CLI 或等效工具，在已核实的目标提交创建指定标签及 Release。保留历史版本的 Beta 发布惯例，除非用户指定 prerelease 或 draft。
- 上传每个组件的 PNG 作为 Release 附件。在发行说明末尾（`Full Changelog` 之后）添加 `## Preview`，按组件名称展示截图，参考 `v0.6.1-beta` 的排版。使用 Markdown 图片语法嵌入对应的 Release 下载 URL，例如 `![HusSteps 示例](https://github.com/mengps/HuskarUI/releases/download/v0.7.1.0-beta/HusSteps.png)`。
- 若标签或 Release 已存在，核对其指向与发布内容，再补充所需说明或图片。发现标签指向冲突时，先与用户确认；保留已有发布附件及其他发行说明。
- 核验 Release 已发布、标签指向正确、截图附件与说明中的链接一致。标签触发 GitHub Actions 自动构建并上传各平台发行包。检查工作流状态，若仍在执行，告知用户；用户要求等待时跟进至完成，处理可恢复的构建或上传失败。
