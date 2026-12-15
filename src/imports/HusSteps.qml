/*
 * HuskarUI
 *
 * Copyright (C) mengps (MenPenS) (MIT License)
 * https://github.com/mengps/HuskarUI
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy of
 * this software and associated documentation files (the "Software"), to deal in
 * the Software without restriction, including without limitation the rights to
 * use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
 * the Software, and to permit persons to whom the Software is furnished to do so,
 * subject to the following conditions:
 * - The above copyright notice and this permission notice shall be included in
 *   all copies or substantial portions of the Software.
 * - The Software is provided "as is", without warranty of any kind, express or
 *   implied, including but not limited to the warranties of merchantability,
 *   fitness for a particular purpose and noninfringement. In no event shall the
 *   authors or copyright holders be liable for any claim, damages or other
 *   liability, whether in an action of contract, tort or otherwise, arising from,
 *   out of or in connection with the Software or the use or other dealings in the
 *   Software.
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as T
import HuskarUI.Basic

T.Control {
    id: control

    enum Type {
        Type_Default,
        Type_Dot,
        Type_Navigation,
        Type_Inline,
        Type_Panel
    }

    enum Status {
        Status_Wait,
        Status_Process,
        Status_Finish,
        Status_Error
    }

    enum Variant {
        Variant_Filled,
        Variant_Outlined
    }

    signal stepClicked(int index)

    property bool animationEnabled: HusTheme.animationEnabled
    property var items: []
    property int current: 0
    property int initial: 0
    property int status: HusSteps.Status_Process
    property int type: HusSteps.Type_Default
    property int variant: HusSteps.Variant_Filled
    property int orientation: Qt.Horizontal
    property int titlePlacement: Qt.Horizontal
    property bool responsive: true
    property bool ellipsis: false
    property bool interactive: false
    property int maxCount: 0
    property real percent: -1
    property real offset: 0
    property var styles: ({})
    property real iconSize: sizeHint === 'small' ? iconSizeSmall : 32
    property real iconSizeSmall: 24
    property real customIconFontSize: 24
    property real iconFontSize: 14
    property real dotCustomIconSize: 12
    property real dotSize: 8
    property real dotCurrentSize: 10
    property real inlineDotSize: 6
    property real cellWidth: 120
    property real inlineCellWidth: 64
    property real descriptionMaxWidth: 16777215
    property real navContentMaxWidth: 16777215
    property real navArrowSize: 18
    property color navArrowColor: HusTheme.Primary.colorTextDisabled
    property real labelGap: 8
    property real lineWidth: 1
    property real responsiveWidth: 576
    property color colorPrimary: themeSource.colorPrimary
    property color colorError: themeSource.colorError
    property color colorText: themeSource.colorText
    property color colorLine: themeSource.colorLine
    property string sizeHint: 'normal'
    property var themeSource: HusTheme.HusSteps

    property Component iconDelegate: null
    property Component contentDelegate: null

    Accessible.role: Accessible.Grouping

    objectName: '__HusSteps__'
    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    font {
        family: themeSource.fontFamily
        pixelSize: parseInt(themeSource.fontSize)
    }
    padding: __private.styles.root?.padding ?? 0
    background: HusRectangle {
        color: __private.styles.root?.color ?? 'transparent'
        radius: __private.styles.root?.radius ?? 0
        border.color: __private.styles.root?.borderColor ?? 'transparent'
        border.width: __private.styles.root?.borderWidth ?? 0
        border.style: __private.styles.root?.borderStyle ?? Qt.SolidLine
    }
    contentItem: Item {
        id: __layout

        readonly property int count: __private.displayItems.length
        readonly property real inlineOffset: __private.inline && !__private.vertical ? Math.max(0, control.offset) : 0
        readonly property real offsetWidth: width * inlineOffset / Math.max(1, count + inlineOffset)
        readonly property real panelTip: Math.min(__private.panelPoint, width / Math.max(1, 3 * count))
        readonly property real regularWidth: __private.regularHorizontal ?
                                             __grid.children.reduce((total, child) => total + (child instanceof StepItem ?
                                                                  child.implicitWidth : 0), 0) +
                                             Math.max(0, count - 1) * __grid.columnSpacing : 0
        readonly property real extraWidth: Math.max(0, width - regularWidth) / Math.max(1, count - 1)

        implicitWidth: {
            if (__private.panel)
                return count * control.cellWidth + Math.max(0, count - 1) * __private.panelPoint;
            if (__private.regularHorizontal)
                return regularWidth;
            return __grid.implicitWidth + inlineOffset * control.inlineCellWidth;
        }
        implicitHeight: __grid.implicitHeight

        GridLayout {
            id: __grid

            LayoutMirroring.enabled: false
            LayoutMirroring.childrenInherit: true

            x: control.mirrored || !__private.inline ? 0 : parent.offsetWidth
            width: parent.width - parent.offsetWidth
            columns: __private.vertical ? 1 : Math.max(1, __private.displayItems.length)
            rowSpacing: __private.inline || !__private.vertical ? 0 : 12
            columnSpacing: __private.stacked || __private.panel || __private.navigation || __private.vertical ? 0 :
                           __private.itemGap
            layoutDirection: control.mirrored ? Qt.RightToLeft : Qt.LeftToRight

            Repeater {
                model: __private.displayItems.length
                delegate: StepItem {}
            }
        }
    }

    QtObject {
        id: __private

        readonly property bool panel: control.type === HusSteps.Type_Panel
        readonly property bool navigation: control.type === HusSteps.Type_Navigation
        readonly property bool inline: control.type === HusSteps.Type_Inline
        readonly property bool dots: control.type === HusSteps.Type_Dot || inline
        readonly property bool vertical: !panel && (control.orientation === Qt.Vertical ||
                                         (control.responsive && control.Window.window &&
                                          control.Window.window.width < control.responsiveWidth))
        readonly property bool stacked: !vertical && !panel && !navigation &&
                                        (dots || control.titlePlacement === Qt.Vertical)
        readonly property bool regularHorizontal: !stacked && !vertical && !panel && !navigation
        readonly property bool small: control.sizeHint === 'small'
        readonly property bool outlined: control.variant === HusSteps.Variant_Outlined
        readonly property bool withProgress: control.type === HusSteps.Type_Default && control.percent >= 0
        readonly property real markerExtent: dots ? Math.max(control.dotSize, control.dotCurrentSize) : control.iconSize
        readonly property real railWidth: dots && !inline ? 2 * control.lineWidth : control.lineWidth
        readonly property real itemGap: small ? 12 : 16
        readonly property real branchGap: stacked || vertical ? (inline ? 0 : vertical ? 6 : 4) : (small ? 8 : 16)
        readonly property real stackedGap: small || inline ? 8 : 12
        readonly property real topInset: inline ? 9 : withProgress ? 4 : navigation ? 12 : 0
        readonly property real titleSize: control.font.pixelSize + (inline ? -2 : small ? 0 : 2)
        readonly property real titleLine: titleSize + 8
        readonly property real contentLine: control.font.pixelSize + 8
        readonly property real subtitleSize: inline ? titleSize : control.font.pixelSize
        readonly property real subtitleLine: inline ? titleLine + 1 : contentLine
        readonly property real headerHeight: panel ? titleLine : Math.max(markerExtent, titleLine)
        readonly property real panelInset: small ? 10 : 14
        readonly property real panelPoint: (2 * (panelInset - 2) + markerExtent + titleLine) * Math.SQRT1_2
        readonly property var styles: {
            const value = control.styles;
            return (typeof value === 'function' ? value(control) : value) ?? ({});
        }
        readonly property int currentIndex: control.current - control.initial
        readonly property var sourceItems: Array.from(control.items ?? []).filter(item => item !== null && item !== undefined)
        readonly property var displayItems: collapsedItems()

        function statusAt(index: int): int {
            const explicitStatus = sourceItems[index]?.status;
            if (explicitStatus !== undefined && explicitStatus !== null)
                return explicitStatus;
            if (index === currentIndex)
                return control.status;
            return index < currentIndex ? HusSteps.Status_Finish : HusSteps.Status_Wait;
        }

        function collapsedItems(): var {
            const count = sourceItems.length;
            if (control.maxCount < 3 || count <= control.maxCount)
                return sourceItems.map((item, index) => ({ sourceIndex: index }));

            const active = Math.max(0, Math.min(currentIndex, count - 1));
            const indexes = new Set([0, active, count - 1]);
            for (let distance = 1; indexes.size < control.maxCount; ++distance) {
                const candidates = [active - distance, active + distance, distance, count - 1 - distance];
                for (const index of candidates) {
                    if (indexes.size === control.maxCount)
                        break;
                    if (index >= 0 && index < count)
                        indexes.add(index);
                }
            }

            const result = [];
            let previous = -1;
            for (const index of Array.from(indexes).sort((a, b) => a - b)) {
                if (index > previous + 1) {
                    result.push({ sourceIndex: -1, from: previous + 1, to: index });
                }
                result.push({ sourceIndex: index });
                previous = index;
            }
            return result;
        }

        function displayStatus(step: var): int {
            if (step.sourceIndex >= 0)
                return statusAt(step.sourceIndex);
            for (let index = step.from; index < step.to; ++index) {
                if (statusAt(index) === HusSteps.Status_Error)
                    return HusSteps.Status_Error;
            }
            return step.to <= currentIndex ? HusSteps.Status_Finish : HusSteps.Status_Wait;
        }
    }

    component StepItem: Item {
        id: __step

        required property int index
        readonly property var entry: __private.displayItems[index]
        readonly property int sourceIndex: entry?.sourceIndex ?? -1
        readonly property var dataItem: __private.sourceItems[sourceIndex] ?? ({})
        readonly property bool collapsed: sourceIndex < 0
        readonly property bool first: index === 0
        readonly property bool last: index + 1 === __private.displayItems.length
        readonly property bool active: !collapsed && sourceIndex === __private.currentIndex
        readonly property bool available: control.enabled && !collapsed && !dataItem.disabled
        readonly property bool clickable: available && control.interactive
        readonly property int stepStatus: entry ? __private.displayStatus(entry) : HusSteps.Status_Wait
        readonly property int nextStatus: last ? HusSteps.Status_Wait : __private.displayStatus(__private.displayItems[index + 1])
        readonly property bool error: stepStatus === HusSteps.Status_Error
        readonly property bool waiting: stepStatus === HusSteps.Status_Wait
        readonly property bool finished: stepStatus === HusSteps.Status_Finish
        readonly property bool processing: stepStatus === HusSteps.Status_Process
        readonly property bool dot: __private.dots && !collapsed
        readonly property bool custom: collapsed || !!dataItem.iconSource || control.iconDelegate !== null
        readonly property bool highlighted: __hover.hovered && !active && clickable
        readonly property bool activeStyle: active && !__private.navigation
        readonly property real markerSize: dot ? (__private.inline ? control.inlineDotSize :
                                                  active ? control.dotCurrentSize : control.dotSize) : __private.markerExtent
        readonly property real blockInset: __private.panel ? __private.panelInset : __private.topInset
        readonly property real navigationWidth: Math.min(width - 2 * control.labelGap,
                                                         __private.markerExtent + control.labelGap +
                                                         Math.min(naturalLabelWidth, control.navContentMaxWidth))
        readonly property real leadingInset: {
            if (__private.panel)
                return __private.panelInset + (first ? 0 : __panelPanel.tip);
            if (__private.navigation)
                return Math.max(0, (width - navigationWidth) / 2);
            return __private.inline ? 4 : 0;
        }
        readonly property real labelStart: __private.stacked || __private.panel ? leadingInset :
                                           leadingInset + __private.markerExtent +
                                           (__private.vertical ? 2 * control.labelGap : control.labelGap)
        readonly property real labelWidth: Math.max(0, __private.navigation ? navigationWidth - __private.markerExtent - control.labelGap :
                                                    width - labelStart - (__private.panel ? __private.panelInset : leadingInset))
        readonly property real subtitleGap: !__private.stacked && __titleText.visible && __subTitleText.visible ? control.labelGap : 0
        readonly property real naturalHeadingWidth: __private.stacked ? Math.max(__titleText.implicitWidth, __subTitleText.implicitWidth) :
                                                    __titleText.implicitWidth + subtitleGap + __subTitleText.implicitWidth
        readonly property real naturalLabelWidth: Math.max(naturalHeadingWidth,
                                                           __details.visible ? Math.min(__descriptionText.implicitWidth,
                                                                                      control.descriptionMaxWidth) : 0)
        readonly property bool headingOnly: __private.regularHorizontal
        readonly property real headingWidth: headingOnly && !last ?
                                             Math.min(naturalHeadingWidth, Math.max(0, labelWidth - __private.branchGap)) :
                                             labelWidth
        readonly property color accent: error ? control.colorError : control.colorPrimary
        readonly property color hoverColor: error ? control.themeSource.colorErrorHover : control.themeSource.colorPrimaryHover
        readonly property color iconBackground: {
            if (__private.outlined)
                return activeStyle ? (waiting ? control.themeSource.colorFill : error ? control.themeSource.colorErrorBg :
                                     control.themeSource.colorPrimaryBg) : control.themeSource.colorContainer;
            if (activeStyle)
                return accent;
            if (highlighted)
                return error ? control.themeSource.colorErrorBgHover : control.themeSource.colorPrimaryBgHover;
            return waiting ? control.themeSource.colorFill : error ? control.themeSource.colorErrorBg :
                                     control.themeSource.colorPrimaryBg;
        }
        readonly property color iconForeground: {
            if (activeStyle && !__private.outlined)
                return control.themeSource.colorOnPrimary;
            if (highlighted)
                return hoverColor;
            if (waiting)
                return __private.outlined ? control.themeSource.colorDisabled : control.themeSource.colorLabel;
            return accent;
        }
        readonly property color titleColor: {
            if (__private.inline)
                return control.themeSource.colorLabel;
            if (__private.panel && active)
                return iconForeground;
            if (highlighted)
                return hoverColor;
            return error ? control.colorError : waiting ? control.themeSource.colorDescription : control.colorText;
        }
        readonly property color contentColor: {
            if (__private.panel && active)
                return iconForeground;
            if (highlighted)
                return hoverColor;
            return error ? control.colorError : activeStyle ? control.colorText : control.themeSource.colorDescription;
        }

        Layout.alignment: Qt.AlignTop
        Layout.fillWidth: __private.vertical || __private.stacked || __private.panel || __private.navigation || !last
        Layout.fillHeight: __private.panel || __private.navigation
        Layout.minimumWidth: 0
        Layout.preferredWidth: {
            if (__private.panel)
                return (__grid.width - Math.max(0, __layout.count - 1) * __layout.panelTip) / Math.max(1, __layout.count) +
                       (first ? 0 : __layout.panelTip);
            if (__private.inline && !__private.vertical)
                return control.inlineCellWidth;
            if (__private.stacked || __private.navigation)
                return control.cellWidth;
            return implicitWidth + (headingOnly && !last ? __layout.extraWidth : 0);
        }

        Accessible.ignored: clickable
        Accessible.role: Accessible.StaticText
        Accessible.name: collapsed ? qsTr('已折叠的步骤') : __titleText.text
        Accessible.description: __descriptionText.text

        z: __private.panel && active ? 1 : 0
        implicitWidth: __private.stacked ? Math.max(markerSize, naturalLabelWidth) :
                       (__private.panel ? 2 * __private.panelInset : __private.markerExtent + control.labelGap) +
                       naturalLabelWidth + (headingOnly && !last ? __private.branchGap : 0)
        implicitHeight: Math.max(blockInset + __private.headerHeight, __details.y + __details.height) +
                        (__private.panel || __private.navigation ? blockInset : 0)

        function leading(position: real, itemWidth: real): real {
            return control.mirrored ? width - position - itemWidth : position;
        }

        // Each chevron extends into the notch of the next panel.
        Canvas {
            id: __panelPanel

            readonly property real strokeWidth: control.lineWidth * (__private.outlined ? 2 : 0)
            readonly property real tip: __layout.panelTip
            readonly property real corner: Number(control.themeSource.panelRadius) - (__private.small ? 2 : 0)
            readonly property color fillColor: __step.iconBackground
            readonly property color strokeColor: __step.waiting ? control.themeSource.colorDisabled : __step.accent

            x: control.mirrored && !__step.last ? -tip : 0
            width: visible ? __step.width + (__step.last ? 0 : tip) : 0
            height: visible ? __step.height : 0
            visible: __private.panel
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            onFillColorChanged: requestPaint()
            onStrokeColorChanged: requestPaint()
            onStrokeWidthChanged: requestPaint()
            onCornerChanged: requestPaint()
            onTipChanged: requestPaint()

            Connections {
                target: control
                function onMirroredChanged() { __panelPanel.requestPaint(); }
                function onLineWidthChanged() { __panelPanel.requestPaint(); }
            }

            Connections {
                target: __step
                function onFirstChanged() { __panelPanel.requestPaint(); }
                function onLastChanged() { __panelPanel.requestPaint(); }
            }

            onPaint: {
                const ctx = getContext('2d');
                ctx.reset();
                ctx.clearRect(0, 0, width, height);
                if (control.mirrored) {
                    ctx.translate(width, 0);
                    ctx.scale(-1, 1);
                }
                const half = strokeWidth / 2;
                const left = half;
                const right = width - half;
                const bottom = height - half;
                const base = __step.last ? right : right - tip;
                const radius = Math.min(corner, height / 2, width / 4);
                ctx.beginPath();
                ctx.moveTo(left + (__step.first ? radius : 0), half);
                ctx.lineTo(base - (__step.last ? radius : 0), half);
                if (__step.last) {
                    ctx.quadraticCurveTo(right, half, right, half + radius);
                    ctx.lineTo(right, bottom - radius);
                    ctx.quadraticCurveTo(right, bottom, right - radius, bottom);
                } else {
                    ctx.lineTo(right, height / 2);
                    ctx.lineTo(base, bottom);
                }
                ctx.lineTo(left + (__step.first ? radius : 0), bottom);
                if (__step.first) {
                    ctx.quadraticCurveTo(left, bottom, left, bottom - radius);
                    ctx.lineTo(left, half + radius);
                    ctx.quadraticCurveTo(left, half, left + radius, half);
                } else {
                    ctx.lineTo(left + tip, height / 2);
                }
                ctx.closePath();
                ctx.fillStyle = fillColor;
                ctx.fill();
                if (strokeWidth > 0) {
                    ctx.strokeStyle = strokeColor;
                    ctx.lineWidth = strokeWidth;
                    ctx.lineJoin = 'round';
                    ctx.stroke();
                } else if (!__step.last) {
                    ctx.beginPath();
                    ctx.moveTo(base, half);
                    ctx.lineTo(right, height / 2);
                    ctx.lineTo(base, bottom);
                    ctx.strokeStyle = control.themeSource.colorContainer;
                    ctx.lineWidth = control.lineWidth;
                    ctx.stroke();
                }
            }
        }

        Rectangle {
            visible: (__private.inline && __hover.hovered) || __button.visualFocus
            anchors.fill: parent
            anchors.leftMargin: __private.inline ? 2 : 0
            anchors.rightMargin: anchors.leftMargin
            radius: 4
            color: __private.inline && __hover.hovered ? control.themeSource.colorFill : 'transparent'
            border.width: __button.visualFocus ? control.lineWidth : 0
            border.color: control.colorPrimary
        }

        Rectangle {
            id: __rail

            readonly property real gap: __private.branchGap
            readonly property real markerY: __step.blockInset + __private.headerHeight / 2
            readonly property real start: __private.stacked ? (__step.width + __step.markerSize) / 2 + gap :
                                          __step.labelStart + __header.width + gap
            readonly property real end: __private.stacked ? __step.width * 1.5 -
                                                            (__private.inline ? __step.markerSize : __private.markerExtent) / 2 - gap :
                                                            __step.width

            visible: !__step.last && !__private.panel && !__private.navigation
            x: __step.leading(__private.vertical ? __step.leadingInset + (__private.markerExtent - width) / 2 : start, width)
            y: __private.vertical ? markerY + __step.markerSize / 2 + gap :
               (__private.stacked ? __step.blockInset + __private.markerExtent / 2 : markerY) - height / 2
            width: __private.vertical ? __private.railWidth : Math.max(0, end - start)
            height: __private.vertical ? Math.max(0, __step.height + __grid.rowSpacing - __step.markerSize / 2 -
                                                  __private.markerExtent / 2 - 2 * gap) : __private.railWidth
            color: __private.styles.itemRail?.color ??
                   (__step.nextStatus === HusSteps.Status_Error ? control.colorError :
                    __step.nextStatus === HusSteps.Status_Wait ? control.colorLine : control.colorPrimary)

            Behavior on color {
                enabled: control.animationEnabled
                ColorAnimation { duration: HusTheme.Primary.durationMid }
            }
        }

        Rectangle {
            x: __private.vertical ? __step.leading(__step.width - width, width) : 0
            y: __private.vertical ? 0 : __step.height - height
            width: __private.vertical ? 2 * control.lineWidth : __step.width
            height: __private.vertical ? __step.height : 2 * control.lineWidth
            visible: __private.navigation && __step.active
            color: control.colorPrimary
        }

        HusIconText {
            x: __private.vertical ? (__step.width - width) / 2 : __step.leading(__step.width - width / 2, width)
            y: __private.vertical ? __step.height + (__grid.rowSpacing - height) / 2 : (__step.height - height) / 2
            z: 2
            visible: __private.navigation && !__step.last
            iconSize: control.navArrowSize
            iconSource: __private.vertical ? HusIcon.DownOutlined : control.mirrored ? HusIcon.LeftOutlined : HusIcon.RightOutlined
            colorIcon: control.navArrowColor
            Accessible.ignored: true
        }

        Item {
            id: __marker

            visible: !__private.panel
            x: __private.stacked ? (__step.width - width) / 2 :
               __step.leading(__step.leadingInset + (__private.markerExtent - width) / 2, width)
            y: __step.blockInset + ((__private.stacked ? __private.markerExtent : __private.headerHeight) - height) / 2
            width: __step.markerSize
            height: width

            Rectangle {
                anchors.fill: parent
                visible: !__step.custom
                radius: __private.styles.itemIcon?.radius ?? width / 2
                color: __private.styles.itemIcon?.color ??
                       (__step.dot ? (__private.outlined ? control.themeSource.colorContainer :
                                    __step.waiting ? control.themeSource.colorDisabled : __step.accent) : __step.iconBackground)
                border.width: __private.outlined ? (__step.dot ? 2 : 1) * control.lineWidth : 0
                border.color: __private.styles.itemIcon?.borderColor ??
                              (__step.highlighted ? __step.hoverColor :
                               __step.waiting ? control.themeSource.colorDisabled : __step.accent)

                Behavior on color {
                    enabled: control.animationEnabled
                    ColorAnimation { duration: HusTheme.Primary.durationMid }
                }
            }

            HusText {
                anchors.centerIn: parent
                visible: !__step.custom && !__step.dot && !__step.finished && !__step.error
                text: __step.sourceIndex + control.initial + 1
                font {
                    family: control.font.family
                    pixelSize: control.iconFontSize
                }
                color: __private.styles.itemIcon?.textColor ?? __step.iconForeground
                Accessible.ignored: true
            }

            HusIconText {
                id: __markerIcon

                anchors.centerIn: parent
                visible: !__customIcon.active && (__step.collapsed || !!__step.dataItem.iconSource || (!__step.dot && (__step.finished || __step.error)))
                iconSource: __step.collapsed ? HusIcon.EllipsisOutlined :
                            __step.dataItem.iconSource || (__step.error ? HusIcon.CloseOutlined : HusIcon.CheckOutlined)
                iconSize: __step.custom ? (__step.dot ? control.dotCustomIconSize : control.customIconFontSize) :
                          control.iconFontSize
                colorIcon: __private.styles.itemIcon?.textColor ??
                           (__step.custom ? (__step.waiting ? control.themeSource.colorDisabled : __step.accent) : __step.iconForeground)
                Accessible.ignored: true

                NumberAnimation on rotation {
                    running: __markerIcon.visible && __markerIcon.iconSource === HusIcon.LoadingOutlined && control.animationEnabled
                    from: 0
                    to: 360
                    loops: Animation.Infinite
                    duration: 1000
                }
            }

            Loader {
                id: __customIcon

                readonly property int stepIndex: __step.sourceIndex + control.initial
                readonly property int stepStatus: __step.stepStatus
                readonly property bool stepActive: __step.active
                readonly property var stepData: __step.dataItem

                anchors.fill: parent
                active: control.iconDelegate !== null && !__step.collapsed && !__private.panel
                sourceComponent: control.iconDelegate
            }

            Loader {
                anchors.fill: parent
                anchors.margins: -4
                active: __private.withProgress && __step.processing && !__step.custom
                sourceComponent: HusProgress {
                    type: HusProgress.Type_Circle
                    percent: Math.min(100, control.percent)
                    barThickness: 2
                    colorBar: control.colorPrimary
                    colorTrack: control.themeSource.colorProgressTrack
                    showInfo: false
                    animationEnabled: control.animationEnabled
                    Accessible.ignored: true
                }
            }
        }

        Item {
            id: __header

            x: __step.leading(__step.labelStart, width)
            y: __private.stacked ? __marker.y + __marker.height + __private.stackedGap : __step.blockInset
            width: __step.headingWidth
            height: __private.stacked ? __titleText.height + __subTitleText.height :
                    Math.max(__private.headerHeight, __titleText.height, __subTitleText.height)
            visible: !__step.collapsed

            HusText {
                id: __titleText

                x: control.mirrored ? parent.width - width : 0
                y: __private.stacked ? 0 : (parent.height - height) / 2
                width: __private.stacked ? parent.width : Math.min(implicitWidth, parent.width -
                                                                  Math.min(__step.subtitleGap, parent.width))
                height: visible ? implicitHeight : 0
                visible: text.length > 0
                text: __step.dataItem.title ?? ''
                textFormat: Text.PlainText
                font {
                    family: control.font.family
                    pixelSize:__private.titleSize
                }
                color: __private.styles.itemTitle?.color ?? __step.titleColor
                lineHeightMode: Text.FixedHeight
                lineHeight: __private.titleLine
                horizontalAlignment: __private.stacked ? Text.AlignHCenter : control.mirrored ? Text.AlignRight : Text.AlignLeft
                elide: control.ellipsis || __private.inline ? Text.ElideRight : Text.ElideNone
                wrapMode: elide === Text.ElideNone ? Text.Wrap : Text.NoWrap
                Accessible.ignored: true
            }

            HusText {
                id: __subTitleText

                x: __private.stacked || control.mirrored ? 0 : __titleText.width + __step.subtitleGap
                y: __private.stacked ? __titleText.height : (parent.height - height) / 2
                width: __private.stacked ? parent.width : Math.max(0, parent.width - __titleText.width - __step.subtitleGap)
                height: visible ? implicitHeight : 0
                visible: text.length > 0
                text: __step.dataItem.subTitle ?? ''
                textFormat: Text.PlainText
                font {
                    family: control.font.family
                    pixelSize:__private.subtitleSize
                }
                color: __private.styles.itemSubtitle?.color ??
                       (__private.inline ? control.themeSource.colorSubtle : __private.panel && __step.active || __step.error ?
                                           __step.contentColor : control.themeSource.colorDescription)
                lineHeightMode: Text.FixedHeight
                lineHeight: __private.subtitleLine
                horizontalAlignment: __titleText.horizontalAlignment
                elide: __titleText.elide
                wrapMode: __titleText.wrapMode
                Accessible.ignored: true
            }
        }

        Item {
            id: __details

            readonly property bool useDelegate: control.contentDelegate !== null && __step.dataItem.content !== undefined

            x: __step.leading(__step.labelStart, width)
            y: __header.y + __header.height
            width: __private.stacked ? __step.labelWidth : Math.min(__step.labelWidth, control.descriptionMaxWidth)
            height: !visible ? 0 : useDelegate ? __customContent.implicitHeight : __descriptionText.implicitHeight
            visible: !__private.inline && !__step.collapsed && (useDelegate || __descriptionText.text.length > 0)

            HusText {
                id: __descriptionText

                visible: !__details.useDelegate
                width: parent.width
                text: typeof __step.dataItem.content === 'string' ? __step.dataItem.content : (__step.dataItem.description ?? '')
                textFormat: Text.PlainText
                font {
                    family: control.font.family
                    pixelSize: control.font.pixelSize
                    italic: __private.styles.itemContent?.italic ?? false
                }
                lineHeightMode: Text.FixedHeight
                lineHeight: __private.contentLine
                color: __private.styles.itemContent?.color ?? __step.contentColor
                horizontalAlignment: __titleText.horizontalAlignment
                elide: __titleText.elide
                wrapMode: __titleText.wrapMode
                Accessible.ignored: true
            }

            Loader {
                id: __customContent

                readonly property int stepIndex: __step.sourceIndex + control.initial
                readonly property var stepData: __step.dataItem

                width: parent.width
                active: __details.visible && __details.useDelegate
                sourceComponent: control.contentDelegate
            }
        }

        HoverHandler {
            id: __hover
            enabled: __step.available && (__step.clickable || __private.inline)
            cursorShape: __step.clickable || __private.inline ? Qt.PointingHandCursor : Qt.ArrowCursor
        }

        HusToolTip {
            visible: __private.inline && __descriptionText.text.length > 0 && (__hover.hovered || __button.activeFocus)
            text: __descriptionText.text
            showArrow: true
        }

        T.AbstractButton {
            id: __button

            anchors.fill: parent
            enabled: __step.clickable
            visible: enabled
            focusPolicy: Qt.StrongFocus
            text: __titleText.text
            onClicked: {
                if (!__step.active)
                    control.stepClicked(__step.sourceIndex + control.initial);
            }
            Keys.onReturnPressed: clicked()
            Keys.onEnterPressed: clicked()

            HoverHandler {
                cursorShape: Qt.PointingHandCursor
            }

            Accessible.description: __descriptionText.text
            Accessible.selected: __step.active
        }
    }
}
