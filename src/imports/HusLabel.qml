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

import QtQuick
import QtQuick.Templates as T
import HuskarUI.Basic

T.Label {
    id: control

    property alias colorText: control.color
    property HusLabelTokens tokens: HusLabelTokens { defaults: HusTheme.HusLabel }
    property HusRadius radiusBg: HusRadius { all: tokens.radiusBg }
    property HusBorder borderBg: HusBorder { color: tokens.colorBorder }
    property color colorBg: enabled ? tokens.colorBg : tokens.colorBgDisabled
    property color colorBorder: tokens.colorBorder
    property string sizeHint: 'normal'
    property real sizeRatio: HusTheme.sizeHint[sizeHint]

    objectName: '__HusLabel__'
    padding: 5 * sizeRatio
    leftPadding: 8 * sizeRatio
    rightPadding: 8 * sizeRatio
    renderType: HusTheme.textRenderType
    color: enabled ? tokens.colorText : tokens.colorTextDisabled
    linkColor: enabled ? tokens.colorLinkText : tokens.colorTextDisabled
    font {
        family: tokens.fontFamily
        pixelSize: parseInt(tokens.fontSize) * sizeRatio
    }
    background: HusRectangleInternal {
        color: control.colorBg
        border.width: control.borderBg.width
        border.color: control.borderBg.color
        border.pixelAligned: control.borderBg.pixelAligned
        radius: control.radiusBg.all
        topLeftRadius: control.radiusBg.topLeft
        topRightRadius: control.radiusBg.topRight
        bottomLeftRadius: control.radiusBg.bottomLeft
        bottomRightRadius: control.radiusBg.bottomRight
    }
}
