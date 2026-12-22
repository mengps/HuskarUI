import QtQuick
import QtQuick.Controls.Basic
import HuskarUI.Basic

import '../../Controls'

Flickable {
    contentHeight: column.height
    ScrollBar.vertical: HusScrollBar { }

    Column {
        id: column
        width: parent.width - 15
        spacing: 30

        DocDescription {
            desc: qsTr(`
# HusSteps 步骤条\n
展示多步骤流程的当前位置和各步骤的状态。\n
* **模块 { HuskarUI.Basic }**\n
* **继承自 { Control }**\n
\n<br/>
\n### 支持的代理：\n
- **iconDelegate: Component** 自定义步骤图标代理，可访问属性：\n
  - \`stepIndex: int\` 步骤索引(含 initial)\n
  - \`stepStatus: enum\` 步骤状态\n
  - \`stepActive: bool\` 是否为当前步骤\n
  - \`stepData: var\` 步骤数据\n
- **contentDelegate: Component** 自定义步骤详情代理，可访问属性：\n
  - \`stepIndex: int\` 步骤索引(含 initial)\n
  - \`stepData: var\` 步骤数据\n
\n<br/>
\n### 支持的属性：\n
属性名 | 类型 | 默认值 | 描述
------ | --- | :---: | ---
animationEnabled | bool | HusTheme.animationEnabled | 是否开启动画
items | array | [] | 步骤数组。修改步骤数据后重新赋值以刷新视图
current | int | 0 | 当前步骤索引
initial | int | 0 | 首个步骤的索引，同时影响步骤编号
status | enum | HusSteps.Status_Process | 当前步骤的状态。支持 Status_Wait、Status_Process、Status_Finish、Status_Error。单项 status 优先
type | enum | HusSteps.Type_Default | 支持 Type_Default、Type_Dot、Type_Navigation、Type_Inline、Type_Panel
variant | enum | HusSteps.Variant_Filled | 支持 Variant_Filled、Variant_Outlined
orientation | enum | Qt.Horizontal | 支持 Qt.Horizontal、Qt.Vertical。面板型保持横向
titlePlacement | enum | Qt.Horizontal | 默认类型横向排列时，设为 Qt.Vertical 可将标题移到图标下方
sizeHint | string | 'normal' | 支持 'normal' 和 'small'
responsive | bool | true | 当窗口宽度小于 responsiveWidth 时自动切换为纵向
ellipsis | bool | false | 文字超出可用宽度时显示省略号
interactive | bool | false | 允许用户通过鼠标或键盘激活步骤
maxCount | int | 0 | 大于等于 3 时限制显示的实际步骤数，折叠区间显示为省略节点
percent | real | -1 | 默认类型的进行中的步骤显示环形进度，范围 0–100
offset | real | 0 | 横向内联类型起始侧留空的步骤列数
iconSize | real | 32 或 iconSizeSmall | 默认及导航类型的步骤图标尺寸，小号时默认取 iconSizeSmall
iconSizeSmall | real | 24 | 小号步骤图标尺寸
customIconFontSize | real | 24 | 自定义图标的字号
iconFontSize | real | 14 | 默认图标内的编号和状态符号字号
dotCustomIconSize | real | 12 | 点状或内联步骤中自定义图标的字号
dotSize | real | 8 | 点状类型的普通圆点尺寸
dotCurrentSize | real | 10 | 点状类型当前步骤的圆点尺寸
inlineDotSize | real | 6 | 内联类型的圆点尺寸
cellWidth | real | 120 | 面板、导航和堆叠布局的步骤参考宽度
inlineCellWidth | real | 64 | 横向内联布局的步骤参考宽度
descriptionMaxWidth | real | 16777215 | 用于计算详情布局的最大宽度
navContentMaxWidth | real | 16777215 | 导航步骤的文字区域最大宽度
navArrowSize | real | 18 | 导航步骤之间的箭头尺寸
navArrowColor | color | HusTheme.Primary.colorTextDisabled | 导航步骤之间的箭头颜色
labelGap | real | 8 | 步骤图标与标题、同行标题与副标题的基础间距
lineWidth | real | 1 | 步骤连线和描边的基础线宽
responsiveWidth | real | 576 | 自动切换为纵向布局的窗口宽度阈值
colorPrimary | color | - | 步骤条主色
colorError | color | - | 步骤条错误色
colorText | color | - | 步骤条正文色
colorLine | color | - | 步骤条连线色
tokens | HusStepsTokens | HusStepsTokens | 步骤条的主题令牌
\n<br/>
\n### {items}支持的属性：\n
属性名 | 类型 | 可选/必选 | 描述
------ | --- | :---: | ---
title | string | 必选 | 标题
subTitle | string | 可选 | 副标题
content | string | 可选 | 详情内容
description | string | 可选 | 详情内容别名，content 为字符串时优先
iconSource | int丨string | 可选 | 自定义步骤图标
status | enum | 可选 | 单项状态，支持 HusSteps.Status_Wait、Status_Process、Status_Finish、Status_Error
disabled | bool | 可选 | 是否禁用
\n<br/>
\n未指定状态的步骤按索引推导。当前步骤之前为已完成，之后为等待。\n
\n<br/>
\n### {styles}支持的属性：\n
\`styles\` 可设置为样式对象，也可设置为接收 HusSteps 实例并返回样式对象的函数。\n
属性名 | 类型 | 可选/必选 | 描述
------ | --- | :---: | ---
root | object | 可选 | 根节点样式，支持 padding、color、radius、borderColor、borderWidth、borderStyle
itemIcon | object | 可选 | 步骤图标样式，支持 radius、color、borderColor、textColor
itemTitle | object | 可选 | 步骤标题样式，支持 color
itemSubtitle | object | 可选 | 步骤副标题样式，支持 color
itemContent | object | 可选 | 步骤详情样式，支持 color、italic
itemRail | object | 可选 | 步骤连线样式，支持 color
\n<br/>
\n### 支持的信号：\n
- \`stepClicked(index: int)\` 用户激活其他可用步骤时发出。应用可在此信号中更新 \`current\`。\n
`)
        }

        ThemeToken {
            source: 'HusSteps'
            historySource: 'https://github.com/mengps/HuskarUI/blob/master/src/imports/HusSteps.qml'
        }

        Description {
            title: qsTr('代码演示')
        }

        CodeBox {
            descTitle: qsTr('基本用法')
            desc: qsTr(`比较默认与小号尺寸下的填充、描边样式。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 24

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: 4
                        delegate: HusSteps {
                            required property int index

                            width: demo.width
                            current: 1
                            items: demo.steps
                            sizeHint: index >= 2 ? 'small' : 'normal'
                            variant: index % 2 ? HusSteps.Variant_Outlined : HusSteps.Variant_Filled
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 24

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: 4
                    delegate: HusSteps {
                        required property int index

                        width: demo.width
                        current: 1
                        items: demo.steps
                        sizeHint: index >= 2 ? 'small' : 'normal'
                        variant: index % 2 ? HusSteps.Variant_Outlined : HusSteps.Variant_Filled
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('步骤运行错误')
            desc: qsTr(`当前步骤为错误状态时，进入该步骤的连线也显示错误色。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                HusSteps {
                    current: 1
                    status: HusSteps.Status_Error
                    items: [
                        { title: qsTr('Finished'), content: qsTr('This is a content') },
                        { title: qsTr('In Process'), content: qsTr('This is a content') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content') }
                    ]
                }
            `
            exampleDelegate: HusSteps {
                current: 1
                status: HusSteps.Status_Error
                items: [
                    { title: qsTr('Finished'), content: qsTr('This is a content') },
                    { title: qsTr('In Process'), content: qsTr('This is a content') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content') }
                ]
            }
        }

        CodeBox {
            descTitle: qsTr('竖直方向的步骤条')
            desc: qsTr(`并排展示普通尺寸和小号的竖向步骤条。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Row {
                    id: demo

                    width: parent.width

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: ['normal', 'small']
                        delegate: HusSteps {
                            required property string modelData

                            width: demo.width / 2
                            sizeHint: modelData
                            orientation: Qt.Vertical
                            current: 1
                            items: demo.steps
                        }
                    }
                }
            `
            exampleDelegate: Row {
                id: demo

                width: parent.width

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: ['normal', 'small']
                    delegate: HusSteps {
                        required property string modelData

                        width: demo.width / 2
                        sizeHint: modelData
                        orientation: Qt.Vertical
                        current: 1
                        items: demo.steps
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('可点击')
            desc: qsTr(`横向和竖向步骤条共享当前索引，点击任一示例都可切换。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 24

                    property int current: 0
                    readonly property var steps: Array.from({ length: 3 }, (_, index) => ({
                        title: qsTr('Step %1').arg(index + 1), content: qsTr('This is a content.')
                    }))

                    HusSteps {
                        width: demo.width
                        items: demo.steps
                        current: demo.current
                        interactive: true
                        onStepClicked: index => demo.current = index
                    }

                    HusDivider { width: demo.width; height: 1 }

                    HusSteps {
                        width: demo.width
                        items: demo.steps
                        current: demo.current
                        interactive: true
                        orientation: Qt.Vertical
                        onStepClicked: index => demo.current = index
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 24

                property int current: 0
                readonly property var steps: Array.from({ length: 3 }, (_, index) => ({
                    title: qsTr('Step %1').arg(index + 1), content: qsTr('This is a content.')
                }))

                HusSteps {
                    width: demo.width
                    items: demo.steps
                    current: demo.current
                    interactive: true
                    onStepClicked: index => demo.current = index
                }

                HusDivider { width: demo.width; height: 1 }

                HusSteps {
                    width: demo.width
                    items: demo.steps
                    current: demo.current
                    interactive: true
                    orientation: Qt.Vertical
                    onStepClicked: index => demo.current = index
                }
            }
        }

        CodeBox {
            descTitle: qsTr('面板式步骤')
            desc: qsTr(`用连续箭头面板展示步骤，对比填充面板和小号描边面板。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    property int current: 0
                    readonly property var steps: [
                        { title: qsTr('Step 1'), subTitle: '00:00', content: qsTr('This is a content.') },
                        { title: qsTr('Step 2'), content: qsTr('This is a content.'), status: HusSteps.Status_Error },
                        { title: qsTr('Step 3'), content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: 2
                        delegate: HusSteps {
                            required property int index

                            width: demo.width
                            type: HusSteps.Type_Panel
                            variant: index === 0 ? HusSteps.Variant_Filled : HusSteps.Variant_Outlined
                            sizeHint: index === 0 ? 'normal' : 'small'
                            items: demo.steps
                            current: demo.current
                            interactive: true
                            onStepClicked: index => demo.current = index
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                property int current: 0
                readonly property var steps: [
                    { title: qsTr('Step 1'), subTitle: '00:00', content: qsTr('This is a content.') },
                    { title: qsTr('Step 2'), content: qsTr('This is a content.'), status: HusSteps.Status_Error },
                    { title: qsTr('Step 3'), content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: 2
                    delegate: HusSteps {
                        required property int index

                        width: demo.width
                        type: HusSteps.Type_Panel
                        variant: index === 0 ? HusSteps.Variant_Filled : HusSteps.Variant_Outlined
                        sizeHint: index === 0 ? 'normal' : 'small'
                        items: demo.steps
                        current: demo.current
                        interactive: true
                        onStepClicked: index => demo.current = index
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('带图标的步骤条')
            desc: qsTr(`用 HusIcon 图标替换编号，加载图标随组件动画开关旋转。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                HusSteps {
                    items: [
                        { title: qsTr('Login'), status: HusSteps.Status_Finish, iconSource: HusIcon.UserOutlined },
                        { title: qsTr('Verification'), status: HusSteps.Status_Finish, iconSource: HusIcon.SolutionOutlined },
                        { title: qsTr('Pay'), status: HusSteps.Status_Process, iconSource: HusIcon.LoadingOutlined },
                        { title: qsTr('Done'), status: HusSteps.Status_Wait, iconSource: HusIcon.SmileOutlined }
                    ]
                }
            `
            exampleDelegate: HusSteps {
                items: [
                    { title: qsTr('Login'), status: HusSteps.Status_Finish, iconSource: HusIcon.UserOutlined },
                    { title: qsTr('Verification'), status: HusSteps.Status_Finish, iconSource: HusIcon.SolutionOutlined },
                    { title: qsTr('Pay'), status: HusSteps.Status_Process, iconSource: HusIcon.LoadingOutlined },
                    { title: qsTr('Done'), status: HusSteps.Status_Wait, iconSource: HusIcon.SmileOutlined }
                ]
            }
        }

        CodeBox {
            descTitle: qsTr('步骤切换')
            desc: qsTr(`通过上一步和下一步按钮切换当前步骤与详情。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    property int current: 0
                    readonly property var steps: [
                        { title: qsTr('First') }, { title: qsTr('Second') }, { title: qsTr('Last') }
                    ]
                    readonly property var contents: [qsTr('First-content'), qsTr('Second-content'), qsTr('Last-content')]

                    HusSteps {
                        width: demo.width
                        current: demo.current
                        items: demo.steps
                    }

                    HusRectangle {
                        width: demo.width
                        height: 260
                        radius: 8
                        color: HusTheme.Primary.colorFillQuaternary
                        border.style: Qt.DashLine
                        border.color: HusTheme.Primary.colorBorder

                        HusText {
                            anchors.centerIn: parent
                            text: demo.contents[demo.current]
                            color: HusTheme.Primary.colorTextTertiary
                        }
                    }

                    Row {
                        spacing: 8

                        HusButton {
                            text: demo.current < demo.steps.length - 1 ? qsTr('Next') : qsTr('Done')
                            type: HusButton.Type_Primary
                            onClicked: {
                                if (demo.current < demo.steps.length - 1)
                                    demo.current++;
                                else
                                    message.success(qsTr('Processing complete!'));
                            }
                        }

                        HusButton {
                            text: qsTr('Previous')
                            visible: demo.current > 0
                            onClicked: demo.current--
                        }
                    }

                    HusMessage { id: message; width: demo.width }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                property int current: 0
                readonly property var steps: [
                    { title: qsTr('First') }, { title: qsTr('Second') }, { title: qsTr('Last') }
                ]
                readonly property var contents: [qsTr('First-content'), qsTr('Second-content'), qsTr('Last-content')]

                HusSteps {
                    width: demo.width
                    current: demo.current
                    items: demo.steps
                }

                HusRectangle {
                    width: demo.width
                    height: 260
                    radius: 8
                    color: HusTheme.Primary.colorFillQuaternary
                    border.style: Qt.DashLine
                    border.color: HusTheme.Primary.colorBorder

                    HusText {
                        anchors.centerIn: parent
                        text: demo.contents[demo.current]
                        color: HusTheme.Primary.colorTextTertiary
                    }
                }

                Row {
                    spacing: 8

                    HusButton {
                        text: demo.current < demo.steps.length - 1 ? qsTr('Next') : qsTr('Done')
                        type: HusButton.Type_Primary
                        onClicked: {
                            if (demo.current < demo.steps.length - 1)
                                demo.current++;
                            else
                                message.success(qsTr('Processing complete!'));
                        }
                    }

                    HusButton {
                        text: qsTr('Previous')
                        visible: demo.current > 0
                        onClicked: demo.current--
                    }
                }

                HusMessage { id: message; width: demo.width }
            }
        }

        CodeBox {
            descTitle: qsTr('标签放置位置与进度')
            desc: qsTr(`标题放在图标下方时，连线位于节点中心；可同时显示环形进度。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 22

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: [-1, 60, 80]
                        delegate: HusSteps {
                            required property int index
                            required property int modelData

                            width: demo.width
                            titlePlacement: Qt.Vertical
                            current: 1
                            percent: modelData
                            ellipsis: index === 0
                            sizeHint: index === 2 ? 'small' : 'normal'
                            items: demo.steps
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 22

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: [-1, 60, 80]
                    delegate: HusSteps {
                        required property int index
                        required property int modelData

                        width: demo.width
                        titlePlacement: Qt.Vertical
                        current: 1
                        percent: modelData
                        ellipsis: index === 0
                        sizeHint: index === 2 ? 'small' : 'normal'
                        items: demo.steps
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('限量展示')
            desc: qsTr(`调整步骤总数或通过按钮移动当前步骤，观察首尾、当前步骤和折叠节点。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    property int current: 3

                    HusText {
                        text: qsTr('Number of Steps')
                        font.family: HusTheme.HusSteps.fontFamily
                        font.pixelSize: 16
                        font.weight: Font.DemiBold
                    }

                    HusSteps {
                        width: demo.width
                        current: demo.current
                        maxCount: 5
                        items: Array.from({ length: count.value }, (_, index) => ({ title: qsTr('Step %1').arg(index + 1) }))
                    }

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 8

                        HusIconButton {
                            iconSource: HusIcon.LeftOutlined
                            enabled: demo.current > 0
                            onClicked: demo.current--
                        }

                        HusInputInteger {
                            id: count

                            width: 120
                            min: 3
                            max: 7
                            value: 7
                            alwaysShowHandler: true
                            Accessible.name: qsTr('Number of Steps')
                            onValueModified: demo.current = Math.floor((value - 1) / 2)
                        }

                        HusIconButton {
                            iconSource: HusIcon.RightOutlined
                            enabled: demo.current < count.value - 1
                            onClicked: demo.current++
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                property int current: 3

                HusText {
                    text: qsTr('Number of Steps')
                    font.family: HusTheme.HusSteps.fontFamily
                    font.pixelSize: 16
                    font.weight: Font.DemiBold
                }

                HusSteps {
                    width: demo.width
                    current: demo.current
                    maxCount: 5
                    items: Array.from({ length: count.value }, (_, index) => ({ title: qsTr('Step %1').arg(index + 1) }))
                }

                Row {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 8

                    HusIconButton {
                        iconSource: HusIcon.LeftOutlined
                        enabled: demo.current > 0
                        onClicked: demo.current--
                    }

                    HusInputInteger {
                        id: count

                        width: 120
                        min: 3
                        max: 7
                        value: 7
                        alwaysShowHandler: true
                        Accessible.name: qsTr('Number of Steps')
                        onValueModified: demo.current = Math.floor((value - 1) / 2)
                    }

                    HusIconButton {
                        iconSource: HusIcon.RightOutlined
                        enabled: demo.current < count.value - 1
                        onClicked: demo.current++
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('点状步骤条')
            desc: qsTr(`对照横向、竖向的填充与描边圆点。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: [HusSteps.Variant_Filled, HusSteps.Variant_Outlined]
                        delegate: HusSteps {
                            required property int modelData

                            width: demo.width
                            type: HusSteps.Type_Dot
                            variant: modelData
                            current: 1
                            items: demo.steps
                        }
                    }

                    HusDivider { width: demo.width; height: 1 }

                    Row {
                        width: demo.width
                        spacing: 16

                        Repeater {
                            model: [HusSteps.Variant_Filled, HusSteps.Variant_Outlined]
                            delegate: HusSteps {
                                required property int modelData

                                width: (demo.width - 16) / 2
                                orientation: Qt.Vertical
                                type: HusSteps.Type_Dot
                                variant: modelData
                                current: 1
                                items: demo.steps
                            }
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: [HusSteps.Variant_Filled, HusSteps.Variant_Outlined]
                    delegate: HusSteps {
                        required property int modelData

                        width: demo.width
                        type: HusSteps.Type_Dot
                        variant: modelData
                        current: 1
                        items: demo.steps
                    }
                }

                HusDivider { width: demo.width; height: 1 }

                Row {
                    width: demo.width
                    spacing: 16

                    Repeater {
                        model: [HusSteps.Variant_Filled, HusSteps.Variant_Outlined]
                        delegate: HusSteps {
                            required property int modelData

                            width: (demo.width - 16) / 2
                            orientation: Qt.Vertical
                            type: HusSteps.Type_Dot
                            variant: modelData
                            current: 1
                            items: demo.steps
                        }
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('自定义点状步骤条')
            desc: qsTr(`自定义圆点代理显示步骤索引和状态，悬停在圆点上查看。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                HusSteps {
                    id: demo

                    type: HusSteps.Type_Dot
                    current: 1
                    items: [qsTr('Finished'), qsTr('In Progress'), qsTr('Waiting'), qsTr('Waiting')].map(title => ({
                        title: title, content: qsTr('You can hover on the dot.')
                    }))

                    iconDelegate: Rectangle {
                        radius: width / 2
                        color: stepStatus === HusSteps.Status_Wait ? demo.colorLine : demo.colorPrimary

                        HoverHandler { id: hover }
                        HusToolTip {
                            visible: hover.hovered
                            showArrow: true
                            text: qsTr('step %1 status: %2').arg(stepIndex).arg(['wait', 'process', 'finish', 'error'][stepStatus])
                        }
                    }
                }
            `
            exampleDelegate: HusSteps {
                id: demo

                type: HusSteps.Type_Dot
                current: 1
                items: [qsTr('Finished'), qsTr('In Progress'), qsTr('Waiting'), qsTr('Waiting')].map(title => ({
                    title: title, content: qsTr('You can hover on the dot.')
                }))

                iconDelegate: Rectangle {
                    radius: width / 2
                    color: stepStatus === HusSteps.Status_Wait ? demo.colorLine : demo.colorPrimary

                    HoverHandler { id: hover }
                    HusToolTip {
                        visible: hover.hovered
                        showArrow: true
                        text: qsTr('step %1 status: %2').arg(stepIndex).arg(['wait', 'process', 'finish', 'error'][stepStatus])
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('导航步骤')
            desc: qsTr(`导航样式使用箭头和活动下划线，多个步骤条可共享选中项。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 24

                    property int current: 0

                    HusSteps {
                        width: demo.width
                        type: HusSteps.Type_Navigation
                        sizeHint: 'small'
                        current: demo.current
                        interactive: true
                        onStepClicked: index => demo.current = index
                        items: [
                            { title: qsTr('Step 1'), subTitle: '00:00:05', status: HusSteps.Status_Finish, content: qsTr('This is a content.') },
                            { title: qsTr('Step 2'), subTitle: '00:01:02', status: HusSteps.Status_Process, content: qsTr('This is a content.') },
                            { title: qsTr('Step 3'), subTitle: qsTr('waiting for longlong time'), status: HusSteps.Status_Wait, content: qsTr('This is a content.') }
                        ]
                    }

                    HusSteps {
                        width: demo.width
                        type: HusSteps.Type_Navigation
                        current: demo.current
                        interactive: true
                        onStepClicked: index => demo.current = index
                        items: [
                            { title: qsTr('Step 1'), status: HusSteps.Status_Finish },
                            { title: qsTr('Step 2'), status: HusSteps.Status_Process },
                            { title: qsTr('Step 3'), status: HusSteps.Status_Wait },
                            { title: qsTr('Step 4'), status: HusSteps.Status_Wait }
                        ]
                    }

                    HusSteps {
                        width: demo.width
                        type: HusSteps.Type_Navigation
                        sizeHint: 'small'
                        current: demo.current
                        interactive: true
                        onStepClicked: index => demo.current = index
                        items: [
                            { title: qsTr('finish 1'), status: HusSteps.Status_Finish },
                            { title: qsTr('finish 2'), status: HusSteps.Status_Finish },
                            { title: qsTr('current process'), status: HusSteps.Status_Process },
                            { title: qsTr('wait'), status: HusSteps.Status_Wait, disabled: true }
                        ]
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 24

                property int current: 0

                HusSteps {
                    width: demo.width
                    type: HusSteps.Type_Navigation
                    sizeHint: 'small'
                    current: demo.current
                    interactive: true
                    onStepClicked: index => demo.current = index
                    items: [
                        { title: qsTr('Step 1'), subTitle: '00:00:05', status: HusSteps.Status_Finish, content: qsTr('This is a content.') },
                        { title: qsTr('Step 2'), subTitle: '00:01:02', status: HusSteps.Status_Process, content: qsTr('This is a content.') },
                        { title: qsTr('Step 3'), subTitle: qsTr('waiting for longlong time'), status: HusSteps.Status_Wait, content: qsTr('This is a content.') }
                    ]
                }

                HusSteps {
                    width: demo.width
                    type: HusSteps.Type_Navigation
                    current: demo.current
                    interactive: true
                    onStepClicked: index => demo.current = index
                    items: [
                        { title: qsTr('Step 1'), status: HusSteps.Status_Finish },
                        { title: qsTr('Step 2'), status: HusSteps.Status_Process },
                        { title: qsTr('Step 3'), status: HusSteps.Status_Wait },
                        { title: qsTr('Step 4'), status: HusSteps.Status_Wait }
                    ]
                }

                HusSteps {
                    width: demo.width
                    type: HusSteps.Type_Navigation
                    sizeHint: 'small'
                    current: demo.current
                    interactive: true
                    onStepClicked: index => demo.current = index
                    items: [
                        { title: qsTr('finish 1'), status: HusSteps.Status_Finish },
                        { title: qsTr('finish 2'), status: HusSteps.Status_Finish },
                        { title: qsTr('current process'), status: HusSteps.Status_Process },
                        { title: qsTr('wait'), status: HusSteps.Status_Wait, disabled: true }
                    ]
                }
            }
        }

        CodeBox {
            descTitle: qsTr('带有进度的步骤')
            desc: qsTr(`基础步骤条的进行中节点可显示百分比圆环。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                HusSteps {
                    current: 1
                    percent: 60
                    items: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]
                }
            `
            exampleDelegate: HusSteps {
                current: 1
                percent: 60
                items: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]
            }
        }

        CodeBox {
            descTitle: qsTr('进度与状态调试')
            desc: qsTr(`切换当前索引、百分比以及状态，对照横竖布局与两种尺寸。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    property int current: 1
                    property int currentStatus: HusSteps.Status_Process
                    property int progress: 0
                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    Flow {
                        width: demo.width
                        spacing: 6

                        HusButton { text: qsTr('Reset percentage'); onClicked: demo.progress = -1 }
                        HusButton { text: qsTr('Percentage +'); onClicked: demo.progress = (Math.max(0, demo.progress) + 10) % 110 }
                        HusButton { text: qsTr('Current +'); onClicked: demo.current = (demo.current + 1) % 3 }

                        Repeater {
                            model: [qsTr('Wait'), qsTr('Process'), qsTr('Finish'), qsTr('Error')]
                            delegate: HusButton {
                                required property int index
                                required property string modelData
                                text: modelData
                                onClicked: demo.currentStatus = index
                            }
                        }
                    }

                    Repeater {
                        model: 4
                        delegate: HusSteps {
                            required property int index

                            width: demo.width
                            sizeHint: index % 2 ? 'small' : 'normal'
                            orientation: index >= 2 ? Qt.Vertical : Qt.Horizontal
                            current: demo.current
                            percent: demo.progress
                            status: demo.currentStatus
                            items: demo.steps
                        }
                    }

                    HusText { text: demo.progress < 0 ? '' : demo.progress }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                property int current: 1
                property int currentStatus: HusSteps.Status_Process
                property int progress: 0
                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                Flow {
                    width: demo.width
                    spacing: 6

                    HusButton { text: qsTr('Reset percentage'); onClicked: demo.progress = -1 }
                    HusButton { text: qsTr('Percentage +'); onClicked: demo.progress = (Math.max(0, demo.progress) + 10) % 110 }
                    HusButton { text: qsTr('Current +'); onClicked: demo.current = (demo.current + 1) % 3 }

                    Repeater {
                        model: [qsTr('Wait'), qsTr('Process'), qsTr('Finish'), qsTr('Error')]
                        delegate: HusButton {
                            required property int index
                            required property string modelData
                            text: modelData
                            onClicked: demo.currentStatus = index
                        }
                    }
                }

                Repeater {
                    model: 4
                    delegate: HusSteps {
                        required property int index

                        width: demo.width
                        sizeHint: index % 2 ? 'small' : 'normal'
                        orientation: index >= 2 ? Qt.Vertical : Qt.Horizontal
                        current: demo.current
                        percent: demo.progress
                        status: demo.currentStatus
                        items: demo.steps
                    }
                }

                HusText { text: demo.progress < 0 ? '' : demo.progress }
            }
        }

        CodeBox {
            descTitle: qsTr('Steps 嵌套 Steps')
            desc: qsTr(`在竖向步骤的详情中嵌入另一组步骤，并同步尺寸。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    HusRadioBlock {
                        id: sizes
                        initCheckedIndex: 1
                        model: [
                            { label: qsTr('Small'), value: 'small' },
                            { label: qsTr('Medium'), value: 'normal' }
                        ]
                    }

                    HusSteps {
                        width: demo.width
                        sizeHint: sizes.currentCheckedValue
                        orientation: Qt.Vertical
                        items: [
                            { title: qsTr('Finished'), content: true },
                            { title: qsTr('In Progress'), description: qsTr('This is a content.') },
                            { title: qsTr('Waiting'), description: qsTr('This is a content.') }
                        ]

                        contentDelegate: HusSteps {
                            padding: 16
                            sizeHint: sizes.currentCheckedValue
                            items: demo.steps
                            styles: ({ root: { borderWidth: 1, borderColor: HusTheme.Primary.colorBorder, radius: 6, padding: 16 } })
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                HusRadioBlock {
                    id: sizes
                    initCheckedIndex: 1
                    model: [
                        { label: qsTr('Small'), value: 'small' },
                        { label: qsTr('Medium'), value: 'normal' }
                    ]
                }

                HusSteps {
                    width: demo.width
                    sizeHint: sizes.currentCheckedValue
                    orientation: Qt.Vertical
                    items: [
                        { title: qsTr('Finished'), content: true },
                        { title: qsTr('In Progress'), description: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), description: qsTr('This is a content.') }
                    ]

                    contentDelegate: HusSteps {
                        padding: 16
                        sizeHint: sizes.currentCheckedValue
                        items: demo.steps
                        styles: ({ root: { borderWidth: 1, borderColor: HusTheme.Primary.colorBorder, radius: 6, padding: 16 } })
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('内联步骤')
            desc: qsTr(`内联步骤适合嵌入列表，详情在悬停时显示。示例使用四张本地头像图片。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    readonly property var rows: [
                        { current: 0, status: HusSteps.Status_Process },
                        { current: 1, status: HusSteps.Status_Error },
                        { current: 2, status: HusSteps.Status_Process },
                        { current: 1, status: HusSteps.Status_Process }
                    ]
                    readonly property var steps: Array.from({ length: 3 }, (_, index) => ({
                        title: qsTr('Step %1').arg(index + 1), content: qsTr('This is Step %1').arg(index + 1)
                    }))

                    Repeater {
                        model: demo.rows
                        delegate: Column {
                            id: row

                            required property int index
                            required property var modelData

                            width: demo.width
                            topPadding: 12
                            spacing: 12

                            Row {
                                x: 18
                                width: row.width - 36
                                spacing: 16

                                Image {
                                    width: 32
                                    height: 32
                                    source: 'steps-avatar-' + row.index + '.png'
                                }

                                Column {
                                    width: parent.width - 48
                                    spacing: 4

                                    HusText {
                                        width: parent.width
                                        font.family: HusTheme.HusSteps.fontFamily
                                        font.pixelSize: 14
                                        text: qsTr('Ant Design Title %1').arg(row.index + 1)
                                        color: HusTheme.Primary.colorPrimary
                                    }

                                    HusText {
                                        width: parent.width
                                        wrapMode: Text.WordWrap
                                        font.family: HusTheme.HusSteps.fontFamily
                                        font.pixelSize: 14
                                        text: qsTr('Ant Design, a design language for background applications, is refined by Ant UED Team')
                                        color: HusTheme.Primary.colorTextTertiary
                                    }

                                    HusSteps {
                                        width: parent.width
                                        topPadding: 10
                                        type: HusSteps.Type_Inline
                                        current: row.modelData.current
                                        status: row.modelData.status
                                        items: demo.steps
                                    }
                                }
                            }

                            HusDivider { width: row.width; height: 1 }
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                readonly property var rows: [
                    { current: 0, status: HusSteps.Status_Process },
                    { current: 1, status: HusSteps.Status_Error },
                    { current: 2, status: HusSteps.Status_Process },
                    { current: 1, status: HusSteps.Status_Process }
                ]
                readonly property var steps: Array.from({ length: 3 }, (_, index) => ({
                    title: qsTr('Step %1').arg(index + 1), content: qsTr('This is Step %1').arg(index + 1)
                }))

                Repeater {
                    model: demo.rows
                    delegate: Column {
                        id: row

                        required property int index
                        required property var modelData

                        width: demo.width
                        topPadding: 12
                        spacing: 12

                        Row {
                            x: 18
                            width: row.width - 36
                            spacing: 16

                            Image {
                                width: 32
                                height: 32
                                source: Qt.resolvedUrl('../../../images/steps-avatar-' + row.index + '.png')
                            }

                            Column {
                                width: parent.width - 48
                                spacing: 4

                                HusText {
                                    width: parent.width
                                    font.family: HusTheme.HusSteps.fontFamily
                                    font.pixelSize: 14
                                    text: qsTr('Ant Design Title %1').arg(row.index + 1)
                                    color: HusTheme.Primary.colorPrimary
                                }

                                HusText {
                                    width: parent.width
                                    wrapMode: Text.WordWrap
                                    font.family: HusTheme.HusSteps.fontFamily
                                    font.pixelSize: 14
                                    text: qsTr('Ant Design, a design language for background applications, is refined by Ant UED Team')
                                    color: HusTheme.Primary.colorTextTertiary
                                }

                                HusSteps {
                                    width: parent.width
                                    topPadding: 10
                                    type: HusSteps.Type_Inline
                                    current: row.modelData.current
                                    status: row.modelData.status
                                    items: demo.steps
                                }
                            }
                        }

                        HusDivider { width: row.width; height: 1 }
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('内联样式组合')
            desc: qsTr(`展示内联副标题、完成态的样式覆盖，以及起始侧留空两列。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    readonly property var steps: Array.from({ length: 5 }, (_, index) => ({
                        title: qsTr('Step %1').arg(index + 1),
                        subTitle: qsTr('Sub Title'),
                        content: qsTr('This is Step %1').arg(index + 1)
                    }))

                    HusSteps {
                        width: demo.width
                        type: HusSteps.Type_Inline
                        current: 1
                        items: demo.steps
                    }

                    HusSteps {
                        width: demo.width
                        type: HusSteps.Type_Inline
                        current: 4
                        status: HusSteps.Status_Finish
                        items: demo.steps
                        styles: ({
                            itemTitle: { color: HusTheme.Primary.colorPrimaryText },
                            itemSubtitle: { color: HusTheme.Primary.colorPrimaryTextActive }
                        })
                    }

                    HusSteps {
                        width: demo.width
                        type: HusSteps.Type_Inline
                        current: 1
                        offset: 2
                        items: demo.steps.slice(2)
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                readonly property var steps: Array.from({ length: 5 }, (_, index) => ({
                    title: qsTr('Step %1').arg(index + 1),
                    subTitle: qsTr('Sub Title'),
                    content: qsTr('This is Step %1').arg(index + 1)
                }))

                HusSteps {
                    width: demo.width
                    type: HusSteps.Type_Inline
                    current: 1
                    items: demo.steps
                }

                HusSteps {
                    width: demo.width
                    type: HusSteps.Type_Inline
                    current: 4
                    status: HusSteps.Status_Finish
                    items: demo.steps
                    styles: ({
                        itemTitle: { color: HusTheme.Primary.colorPrimaryText },
                        itemSubtitle: { color: HusTheme.Primary.colorPrimaryTextActive }
                    })
                }

                HusSteps {
                    width: demo.width
                    type: HusSteps.Type_Inline
                    current: 1
                    offset: 2
                    items: demo.steps.slice(2)
                }
            }
        }

        CodeBox {
            descTitle: qsTr('变体调试')
            desc: qsTr(`对比不同布局和描边变体在错误状态或显示进度时的外观。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    property int current: 1
                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: [
                            [{ variant: HusSteps.Variant_Filled, type: HusSteps.Type_Default }],
                            [{ type: HusSteps.Type_Default }],
                            [{ type: HusSteps.Type_Default, small: true }],
                            [{ type: HusSteps.Type_Default, small: true, percent: 60 }],
                            [{ type: HusSteps.Type_Default, vertical: true, percent: 60 },
                             { type: HusSteps.Type_Default, vertical: true, small: true, percent: 60 }],
                            [{ type: HusSteps.Type_Default, vertical: true },
                             { type: HusSteps.Type_Default, vertical: true, small: true }],
                            [{ type: HusSteps.Type_Dot, small: true }],
                            [{ type: HusSteps.Type_Dot, vertical: true, small: true },
                             { type: HusSteps.Type_Navigation, vertical: true, small: true }],
                            [],
                            [{ type: HusSteps.Type_Dot, maxWidth: 140 }],
                            [{ type: HusSteps.Type_Default, stacked: true, maxWidth: 140 }],
                            [{ type: HusSteps.Type_Default, stacked: true, small: true, maxWidth: 140 }]
                        ]
                        delegate: Row {
                            id: group

                            required property var modelData

                            width: demo.width
                            spacing: 16

                            HusDivider {
                                width: group.width
                                height: 1
                                visible: group.modelData.length === 0
                            }

                            Repeater {
                                model: group.modelData
                                delegate: HusSteps {
                                    required property var modelData

                                    width: modelData.vertical ? Math.min(210, (group.width - group.spacing) / 2) : group.width
                                    current: demo.current
                                    interactive: true
                                    onStepClicked: index => demo.current = index
                                    type: modelData.type
                                    variant: modelData.variant ?? HusSteps.Variant_Outlined
                                    sizeHint: modelData.small ? 'small' : 'normal'
                                    orientation: modelData.vertical ? Qt.Vertical : Qt.Horizontal
                                    titlePlacement: modelData.stacked ? Qt.Vertical : Qt.Horizontal
                                    percent: modelData.percent ?? -1
                                    items: demo.steps.map((item, index) => Object.assign({}, item, {
                                        status: index === 1 && modelData.percent === undefined ? HusSteps.Status_Error : undefined
                                    }))
                                    descriptionMaxWidth: modelData.maxWidth ?? 16777215
                                }
                            }
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                property int current: 1
                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: [
                        [{ variant: HusSteps.Variant_Filled, type: HusSteps.Type_Default }],
                        [{ type: HusSteps.Type_Default }],
                        [{ type: HusSteps.Type_Default, small: true }],
                        [{ type: HusSteps.Type_Default, small: true, percent: 60 }],
                        [{ type: HusSteps.Type_Default, vertical: true, percent: 60 },
                         { type: HusSteps.Type_Default, vertical: true, small: true, percent: 60 }],
                        [{ type: HusSteps.Type_Default, vertical: true },
                         { type: HusSteps.Type_Default, vertical: true, small: true }],
                        [{ type: HusSteps.Type_Dot, small: true }],
                        [{ type: HusSteps.Type_Dot, vertical: true, small: true },
                         { type: HusSteps.Type_Navigation, vertical: true, small: true }],
                        [],
                        [{ type: HusSteps.Type_Dot, maxWidth: 140 }],
                        [{ type: HusSteps.Type_Default, stacked: true, maxWidth: 140 }],
                        [{ type: HusSteps.Type_Default, stacked: true, small: true, maxWidth: 140 }]
                    ]
                    delegate: Row {
                        id: group

                        required property var modelData

                        width: demo.width
                        spacing: 16

                        HusDivider {
                            width: group.width
                            height: 1
                            visible: group.modelData.length === 0
                        }

                        Repeater {
                            model: group.modelData
                            delegate: HusSteps {
                                required property var modelData

                                width: modelData.vertical ? Math.min(210, (group.width - group.spacing) / 2) : group.width
                                current: demo.current
                                interactive: true
                                onStepClicked: index => demo.current = index
                                type: modelData.type
                                variant: modelData.variant ?? HusSteps.Variant_Outlined
                                sizeHint: modelData.small ? 'small' : 'normal'
                                orientation: modelData.vertical ? Qt.Vertical : Qt.Horizontal
                                titlePlacement: modelData.stacked ? Qt.Vertical : Qt.Horizontal
                                percent: modelData.percent ?? -1
                                items: demo.steps.map((item, index) => Object.assign({}, item, {
                                    status: index === 1 && modelData.percent === undefined ? HusSteps.Status_Error : undefined
                                }))
                                descriptionMaxWidth: modelData.maxWidth ?? 16777215
                            }
                        }
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('组件属性')
            desc: qsTr(`直接设置属性来调整图标、圆点和文字区域的最大宽度。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]
                    readonly property var icons: [
                        { title: qsTr('Login'), status: HusSteps.Status_Finish, iconSource: HusIcon.UserOutlined },
                        { title: qsTr('Verification'), status: HusSteps.Status_Finish, iconSource: HusIcon.SolutionOutlined },
                        { title: qsTr('Pay'), status: HusSteps.Status_Process, iconSource: HusIcon.LoadingOutlined },
                        { title: qsTr('Done'), status: HusSteps.Status_Wait, iconSource: HusIcon.SmileOutlined }
                    ]
                    readonly property var navItems: [
                        { title: qsTr('Step 1'), subTitle: '00:00:05', status: HusSteps.Status_Finish, content: qsTr('This is a content.') },
                        { title: qsTr('Step 2'), subTitle: '00:01:02', status: HusSteps.Status_Process, content: qsTr('This is a content.') },
                        { title: qsTr('Step 3'), subTitle: qsTr('waiting for longlong time'), status: HusSteps.Status_Wait, content: qsTr('This is a content.') }
                    ]

                    Repeater {
                        model: [
                            { type: HusSteps.Type_Default, steps: demo.steps },
                            { type: HusSteps.Type_Default, steps: demo.steps, small: true },
                            { type: HusSteps.Type_Default, steps: demo.icons, current: 0 },
                            { type: HusSteps.Type_Dot, steps: demo.steps },
                            { type: HusSteps.Type_Navigation, steps: demo.navItems }
                        ]
                        delegate: HusSteps {
                            required property var modelData

                            width: demo.width
                            current: modelData.current ?? 1
                            type: modelData.type
                            sizeHint: modelData.small ? 'small' : 'normal'
                            items: modelData.steps
                            iconSize: modelData.small ? iconSizeSmall : 20
                            iconSizeSmall: 16
                            iconFontSize: 12
                            customIconFontSize: 32
                            dotSize: 20
                            dotCurrentSize: 24
                            navArrowColor: '#163cff'
                            navContentMaxWidth: 100
                            descriptionMaxWidth: 100
                        }
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), subTitle: qsTr('Left 00:00:08'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]
                readonly property var icons: [
                    { title: qsTr('Login'), status: HusSteps.Status_Finish, iconSource: HusIcon.UserOutlined },
                    { title: qsTr('Verification'), status: HusSteps.Status_Finish, iconSource: HusIcon.SolutionOutlined },
                    { title: qsTr('Pay'), status: HusSteps.Status_Process, iconSource: HusIcon.LoadingOutlined },
                    { title: qsTr('Done'), status: HusSteps.Status_Wait, iconSource: HusIcon.SmileOutlined }
                ]
                readonly property var navItems: [
                    { title: qsTr('Step 1'), subTitle: '00:00:05', status: HusSteps.Status_Finish, content: qsTr('This is a content.') },
                    { title: qsTr('Step 2'), subTitle: '00:01:02', status: HusSteps.Status_Process, content: qsTr('This is a content.') },
                    { title: qsTr('Step 3'), subTitle: qsTr('waiting for longlong time'), status: HusSteps.Status_Wait, content: qsTr('This is a content.') }
                ]

                Repeater {
                    model: [
                        { type: HusSteps.Type_Default, steps: demo.steps },
                        { type: HusSteps.Type_Default, steps: demo.steps, small: true },
                        { type: HusSteps.Type_Default, steps: demo.icons, current: 0 },
                        { type: HusSteps.Type_Dot, steps: demo.steps },
                        { type: HusSteps.Type_Navigation, steps: demo.navItems }
                    ]
                    delegate: HusSteps {
                        required property var modelData

                        width: demo.width
                        current: modelData.current ?? 1
                        type: modelData.type
                        sizeHint: modelData.small ? 'small' : 'normal'
                        items: modelData.steps
                        iconSize: modelData.small ? iconSizeSmall : 20
                        iconSizeSmall: 16
                        iconFontSize: 12
                        customIconFontSize: 32
                        dotSize: 20
                        dotCurrentSize: 24
                        navArrowColor: '#163cff'
                        navContentMaxWidth: 100
                        descriptionMaxWidth: 100
                    }
                }
            }
        }

        CodeBox {
            descTitle: qsTr('自定义语义部位样式')
            desc: qsTr(`为容器、图标和详情设置样式，也可根据当前类型返回样式。`)
            code: `
                import QtQuick
                import HuskarUI.Basic

                Column {
                    id: demo

                    width: parent.width
                    spacing: 16

                    readonly property var steps: [
                        { title: qsTr('Finished'), content: qsTr('This is a content.') },
                        { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                        { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                    ]

                    readonly property var frame: ({
                        padding: 16,
                        radius: 6,
                        borderWidth: 2,
                        borderColor: HusTheme.Primary.colorBorder,
                        borderStyle: Qt.DashLine
                    })

                    HusSteps {
                        width: demo.width
                        current: 1
                        items: demo.steps
                        styles: ({
                            root: demo.frame,
                            itemIcon: { radius: iconSize * 0.3 },
                            itemContent: { italic: true }
                        })
                    }

                    HusSteps {
                        width: demo.width
                        current: 1
                        type: HusSteps.Type_Navigation
                        items: demo.steps
                        styles: steps => ({
                            root: Object.assign({}, demo.frame, {
                                borderColor: steps.type === HusSteps.Type_Navigation ? '#1890ff' : demo.frame.borderColor
                            })
                        })
                    }
                }
            `
            exampleDelegate: Column {
                id: demo

                width: parent.width
                spacing: 16

                readonly property var steps: [
                    { title: qsTr('Finished'), content: qsTr('This is a content.') },
                    { title: qsTr('In Progress'), content: qsTr('This is a content.') },
                    { title: qsTr('Waiting'), content: qsTr('This is a content.') }
                ]

                readonly property var frame: ({
                    padding: 16,
                    radius: 6,
                    borderWidth: 2,
                    borderColor: HusTheme.Primary.colorBorder,
                    borderStyle: Qt.DashLine
                })

                HusSteps {
                    width: demo.width
                    current: 1
                    items: demo.steps
                    styles: ({
                        root: demo.frame,
                        itemIcon: { radius: iconSize * 0.3 },
                        itemContent: { italic: true }
                    })
                }

                HusSteps {
                    width: demo.width
                    current: 1
                    type: HusSteps.Type_Navigation
                    items: demo.steps
                    styles: steps => ({
                        root: Object.assign({}, demo.frame, {
                            borderColor: steps.type === HusSteps.Type_Navigation ? '#1890ff' : demo.frame.borderColor
                        })
                    })
                }
            }
        }
    }
}
