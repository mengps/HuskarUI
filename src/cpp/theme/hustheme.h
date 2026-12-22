#ifndef HUSTHEME_H
#define HUSTHEME_H

#include "husglobal.h"
#include "themeengine.h"

#include <QtQml/qqml.h>

class HUSKARUI_EXPORT HusTheme : public qthemekit::ThemeEngine
{
    Q_OBJECT
    QML_SINGLETON
    QML_NAMED_ELEMENT(HusTheme)

public:
    static HusTheme *instance();
    static HusTheme *create(QQmlEngine *, QJSEngine *);

#define HUS_THEME_COMPONENT(name) \
    Q_PROPERTY(QVariantMap name READ name NOTIFY name##Changed FINAL) \
    QVariantMap name() const { return componentTheme(QStringLiteral(#name)); } \
    Q_SIGNAL void name##Changed();

    HUS_THEME_COMPONENT(HusAutoComplete)
    HUS_THEME_COMPONENT(HusBreadcrumb)
    HUS_THEME_COMPONENT(HusButton)
    HUS_THEME_COMPONENT(HusCaptionButton)
    HUS_THEME_COMPONENT(HusCard)
    HUS_THEME_COMPONENT(HusCarousel)
    HUS_THEME_COMPONENT(HusCheckBox)
    HUS_THEME_COMPONENT(HusCollapse)
    HUS_THEME_COMPONENT(HusColorPicker)
    HUS_THEME_COMPONENT(HusCopyableText)
    HUS_THEME_COMPONENT(HusDateTimePicker)
    HUS_THEME_COMPONENT(HusDivider)
    HUS_THEME_COMPONENT(HusDrawer)
    HUS_THEME_COMPONENT(HusEmpty)
    HUS_THEME_COMPONENT(HusGroupBox)
    HUS_THEME_COMPONENT(HusIconText)
    HUS_THEME_COMPONENT(HusImage)
    HUS_THEME_COMPONENT(HusImagePreview)
    HUS_THEME_COMPONENT(HusImagePreviewPanel)
    HUS_THEME_COMPONENT(HusInput)
    HUS_THEME_COMPONENT(HusLabel)
    HUS_THEME_COMPONENT(HusMenu)
    HUS_THEME_COMPONENT(HusMessage)
    HUS_THEME_COMPONENT(HusModal)
    HUS_THEME_COMPONENT(HusMultiCheckBox)
    HUS_THEME_COMPONENT(HusMultiSelect)
    HUS_THEME_COMPONENT(HusNotification)
    HUS_THEME_COMPONENT(HusPagination)
    HUS_THEME_COMPONENT(HusPopconfirm)
    HUS_THEME_COMPONENT(HusPopover)
    HUS_THEME_COMPONENT(HusPopup)
    HUS_THEME_COMPONENT(HusProgress)
    HUS_THEME_COMPONENT(HusRadio)
    HUS_THEME_COMPONENT(HusRadioBlock)
    HUS_THEME_COMPONENT(HusRate)
    HUS_THEME_COMPONENT(HusScrollBar)
    HUS_THEME_COMPONENT(HusSegmented)
    HUS_THEME_COMPONENT(HusSelect)
    HUS_THEME_COMPONENT(HusSlider)
    HUS_THEME_COMPONENT(HusSpin)
    HUS_THEME_COMPONENT(HusSplitView)
    HUS_THEME_COMPONENT(HusSteps)
    HUS_THEME_COMPONENT(HusSwitch)
    HUS_THEME_COMPONENT(HusTabView)
    HUS_THEME_COMPONENT(HusTableView)
    HUS_THEME_COMPONENT(HusTag)
    HUS_THEME_COMPONENT(HusTextArea)
    HUS_THEME_COMPONENT(HusTimeline)
    HUS_THEME_COMPONENT(HusToolTip)
    HUS_THEME_COMPONENT(HusTour)
    HUS_THEME_COMPONENT(HusTransfer)
    HUS_THEME_COMPONENT(HusTreeView)

#undef HUS_THEME_COMPONENT

private:
    explicit HusTheme(QObject *parent = nullptr);
};

#endif // HUSTHEME_H
