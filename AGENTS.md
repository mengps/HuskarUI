# HuskarUI 开发指南

HuskarUI 是参考 Ant Design 的 Qt Quick/QML 组件库，采用 MIT 许可和 C++17。按 README 和 CI 使用 Qt 6.7 及以上版本，CMake 的最低查找版本为 6.5。以下命令均在仓库根目录执行。

## 开始修改前

- 用 `git status --short` 检查工作区，保留已有改动。跨仓库管理使用 `repo`，本仓库的第三方依赖使用 Git 子模块。
- 写 HuskarUI 代码前先查询组件 API。只通过脚本查询 `guide.metainfo.json`，不要整份读取。若文档与实现不一致，核对对应的 QML 和 C++ 声明。

```sh
meta=.agents/skills/huskarui
python3 "$meta/query_metainfo.py" "$meta/guide.metainfo.json" HusButton --exact
```

将 `HusButton --exact` 换成 `list` 可列出组件，换成 `button` 可按关键词搜索。

## 按任务定位文件

| 任务 | 修改位置与注意事项 |
| --- | --- |
| 实现组件 | `src/imports/HusButton.qml` 属于 `HuskarUI.Basic`。需要在 Qt Designer 展示时，补充 `src/designer/huskaruibasic.metainfo`。 |
| 注册 C++ 类型 | 在 `src/cpp/` 使用 `QML_ELEMENT` 或 `QML_NAMED_ELEMENT`，单例加 `QML_SINGLETON`。导出宏为 `HUSKARUI_EXPORT`。 |
| 处理 Qt 版本差异 | 查看 `src/CMakeLists.txt` 中的私有模块检测，尤其是 TreeModel 和 QQuickDoubleSpinBox 的编译条件。 |
| 修改无边框窗口 | `src_impl/` 提供 `HuskarUI.Impl` 模块和 `HusWindowAgent`，桌面实现依赖 qwindowkit。 |
| 调整版本号 | 修改根 `CMakeLists.txt` 中的 `HUSKARUI_VERSION_{MAJOR,MINOR,PATCH,TWEAK}`。 |

### 组件与主题

`src/CMakeLists.txt` 通过 `hus_get_dir_sources` 收集 `imports/*.qml` 和 `resources/theme/*.json`。**新增、删除或重命名这些文件后，重新运行 CMake 配置**，无需逐个列入源文件清单。

组件通过 `property var themeSource: HusTheme.HusButton` 读取主题，例如 `themeSource.colorText`。新增独立组件主题时，以 `HusButton` 为例核对四处，名称保持一致。

1. 在 `src/resources/theme/HusButton.json` 定义组件的 `__style__`，优先用 `@token` 引用全局值。
2. 在同目录 `Index.json` 的 `__component__` 中添加 `"HusButton": ":/HuskarUI/resources/theme/HusButton.json"`。
3. 在 `src/cpp/theme/hustheme.h` 声明 `HUS_PROPERTY_READONLY(QVariantMap, HusButton)`。
4. 在 `src/cpp/theme/hustheme.cpp` 的 `initializeComponentPropertyHash()` 中添加 `ADD_COMPONENT_PROPERTY(HusButton)`。

全局 token 见 `Index.json` 的 `__init__` 和 `__style__`。颜色按浅色、深色排列，例如 `"#f5f5f5|#181818"`。运行时自定义主题使用 `HusTheme.installIndexTheme()` 或 `HusTheme.installComponentTheme()`。

### Gallery 与生成文档

- 组件文档和示例源自 `gallery/ui/Examples/`。例如 `HusButton` 对应 `General/ExpButton.qml`。修改公开 API 时同步检查 `DocDescription`、`Description`、`ThemeToken` 和 `CodeBox`，内部链接写作 `[按钮](internal://HusButton)`。
- 新增或移动页面时，更新 `gallery/ui/Global.qml` 的 `galleryModel` 和 `gallery/CMakeLists.txt` 的 `QML_FILES`。新增组件还需在 `utils/extract_docs.py` 的 `sources_table` 中登记源文件。
- **不要手改生成物。** `python3 utils/main.py` 会先删除并重建 `docs/`，同时覆盖 `.agents/skills/huskarui/guide.metainfo.json`。更新文档时，先检查这两处是否有需要保留的改动，确认已安装 `loguru`，再从根目录运行脚本并核对差异。

## QML 约定

- 保留源文件的 MIT 许可头。使用 4 空格缩进，优先用 `const` / `let` 和 `===` / `!==`。
- 按 `QtQuick` → `QtQuick.*` → `HuskarUI.Basic` 的顺序导入。控件优先继承模板，如 `import QtQuick.Templates as T` 后使用 `T.Button`。
- 组件名用 PascalCase，属性、函数和 id 用 camelCase。根对象可用 `id: control`，组件内部对象的 id 必须以 `__` 开头，如 `__layout`。枚举常量如 `Type_Default`、`Shape_Circle`。
- 根对象只声明公开接口。内部状态、派生属性和辅助函数放入 `QtObject { id: __private }`，通过 `__private.xxx` 访问。根属性加 `__` 前缀仍会暴露给调用方。
- 同时设置 `anchors`、`font` 等同一分组的多个子属性时，使用分组块。

```qml
anchors {
    fill: parent
    margins: 8
}
```

## 版本发布

- 发布 HuskarUI 时使用 `.agents/skills/huskarui-release/SKILL.md` 中的发布流程。
- 当 `HUSKARUI_VERSION_PATCH` 增加时，对比上一发行标签与本次待发布提交，确定本次新增的公开组件。
- 为每个新增组件从 Gallery 的实际示例中选取具有代表性的用法，使用 `.agents/skills/qmlpreviewer` 渲染清晰的 PNG 截图并检查显示效果。
- 将截图以组件名称命名（如 `HusSteps.png`），上传至对应的 GitHub Release，并在发行说明末尾（`Full Changelog` 之后）的 `## Preview` 部分嵌入展示。一个版本新增多个组件时须逐一覆盖。

## 构建与验证

已有构建目录时，先核对 `build/CMakeCache.txt` 中的 Qt 路径、生成器和构建类型。配置匹配时直接构建，需要重新收集文件时先执行 `cmake -S . -B build`。

```sh
cmake --build build --parallel 4
```

首次构建时，初始化 `qwindowkit` 和 `QR-Code-generator` 子模块。以下为 Linux 单配置 Ninja 示例，按本机 Qt 安装位置调整路径。

```sh
git submodule update --init --recursive
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_PREFIX_PATH="$HOME/Qt/6.8.9/gcc_64"
cmake --build build --parallel 4
```

- Windows 使用 Ninja 时先加载 MSVC 开发环境。Visual Studio 等多配置生成器在构建时用 `--config Release` 选择配置。各平台构建命令见 `.github/workflows/`。
- `BUILD_HUSKARUI_GALLERY` 默认开启，`BUILD_HUSKARUI_STATIC_LIBRARY` 默认关闭。桌面平台默认构建 qwindowkit，可用 `-DBUILD_HUSKARUI_ON_DESKTOP_PLATFORM=OFF` 关闭。
- 日常构建无需安装。**默认安装会写入 Qt SDK**。要隔离安装，在配置时加上 `-DINSTALL_HUSKARUI_IN_DEFAULT_LOCATION=OFF -DHUSKARUI_INSTALL_DIRECTORY="$PWD/build/install"`，构建后执行 `cmake --install build`。

### 交付检查

- 修改后至少确认构建通过。CI 只验证构建。UI 改动还需运行 `bin/<BuildType>/Gallery` 验证相关交互，或按 `.agents/skills/qmlpreviewer/SKILL.md` 截图检查。主题改动检查浅色和深色两种模式。
- 提交前检查 `git diff --check` 和 `git status --short`。提交信息使用简体中文，例如 `fix(steps): 修正步骤条标题对齐`。说明实际完成的验证及未覆盖项。
- 由 Codex 参与完成的提交，在提交信息末尾添加 `Co-authored-by: Codex <codex@openai.com>`，保留项目原有的 Git 作者身份。
