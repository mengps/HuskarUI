#ifndef HUSTHEMETYPES_P_H
#define HUSTHEMETYPES_P_H

#include "colorgenerator.h"
#include "radiusgenerator.h"
#include "sizegenerator.h"
#include "systemthemehelper.h"
#include "themeengine.h"
#include "themefunctions.h"

#include <QtQml/qqml.h>

using HusColorGenerator = qthemekit::ColorGenerator;
using HusRadiusGenerator = qthemekit::RadiusGenerator;
using HusSizeGenerator = qthemekit::SizeGenerator;
using HusSystemThemeHelper = qthemekit::SystemThemeHelper;
using HusThemeFunctions = qthemekit::ThemeFunctions;

struct HusThemeEngineRegistration
{
    Q_GADGET
    QML_FOREIGN(qthemekit::ThemeEngine)
    QML_ANONYMOUS
};

struct HusThemeFunctionsRegistration
{
    Q_GADGET
    QML_FOREIGN(qthemekit::ThemeFunctions)
    QML_NAMED_ELEMENT(HusThemeFunctions)
    QML_SINGLETON
};

struct HusColorGeneratorRegistration
{
    Q_GADGET
    QML_FOREIGN(qthemekit::ColorGenerator)
    QML_NAMED_ELEMENT(HusColorGenerator)
};

struct HusSizeGeneratorRegistration
{
    Q_GADGET
    QML_FOREIGN(qthemekit::SizeGenerator)
    QML_NAMED_ELEMENT(HusSizeGenerator)
};

struct HusRadiusGeneratorRegistration
{
    Q_GADGET
    QML_FOREIGN(qthemekit::RadiusGenerator)
    QML_NAMED_ELEMENT(HusRadiusGenerator)
};

struct HusSystemThemeHelperRegistration
{
    Q_GADGET
    QML_FOREIGN(qthemekit::SystemThemeHelper)
    QML_NAMED_ELEMENT(HusSystemThemeHelper)
};

#endif // HUSTHEMETYPES_P_H
