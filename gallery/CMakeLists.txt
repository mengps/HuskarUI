cmake_minimum_required(VERSION 3.16)

project(Gallery VERSION ${HUSKARUI_VERSION} LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 17)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin/${CMAKE_BUILD_TYPE})
find_package(Qt6 6.5 COMPONENTS Quick REQUIRED)

qt_standard_project_setup(REQUIRES 6.5)

#Add HuskarUIHelper
include(${CMAKE_CURRENT_LIST_DIR}/../.cmake/HuskarUIHelper.cmake)

set(GALLERY_RC_FILE "")
if(WIN32)
    set(GALLERY_RC_FILE ${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}_Resource.rc)
    hus_add_win_rc(${PROJECT_NAME}
        COMMENTS "HuskarUI Gallery"
        NAME "${PROJECT_NAME}.exe"
        COMPANY "HuskarUI"
        DESCRIPTION ""
        VERSION "${PROJECT_VERSION}"
        COPYRIGHT "Copyright (C) 2026 mengps. All rights reserved."
        ICONS ../resources/v2/huskarui_new_square.ico
        OUTPUT_FILE "${GALLERY_RC_FILE}"
    )
endif()

qt_add_executable(${PROJECT_NAME})

if(QT_KNOWN_POLICY_QTP0004)
    qt_policy(SET QTP0004 NEW)
endif()

qt_add_qml_module(${PROJECT_NAME}
    URI Gallery
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}
    RESOURCE_PREFIX "/"
    QML_FILES
        ui/Examples/General/ExpWindow.qml
        ui/Examples/General/ExpButton.qml
        ui/Examples/General/ExpIconButton.qml
        ui/Examples/General/ExpCaptionButton.qml
        ui/Examples/General/ExpIconText.qml
        ui/Examples/General/ExpCopyableText.qml
        ui/Examples/General/ExpRectangle.qml
        ui/Examples/General/ExpPopup.qml
        ui/Examples/General/ExpText.qml
        ui/Examples/General/ExpButtonBlock.qml
        ui/Examples/General/ExpCaptionBar.qml
        ui/Examples/General/ExpMoveMouseArea.qml
        ui/Examples/General/ExpResizeMouseArea.qml
        ui/Examples/General/ExpRadius.qml
        ui/Examples/General/ExpLabel.qml
        ui/Examples/General/ExpFrame.qml
        ui/Examples/General/ExpPage.qml
        ui/Examples/General/ExpBorder.qml
        ui/Examples/DataEntry/ExpSwitch.qml
        ui/Examples/DataEntry/ExpSlider.qml
        ui/Examples/DataEntry/ExpSelect.qml
        ui/Examples/DataEntry/ExpInput.qml
        ui/Examples/DataEntry/ExpOTPInput.qml
        ui/Examples/DataEntry/ExpRate.qml
        ui/Examples/DataEntry/ExpRadio.qml
        ui/Examples/DataEntry/ExpRadioBlock.qml
        ui/Examples/DataEntry/ExpCheckBox.qml
        ui/Examples/DataEntry/ExpAutoComplete.qml
        ui/Examples/DataEntry/ExpInputInteger.qml
        ui/Examples/DataEntry/ExpInputNumber.qml
        ui/Examples/DataEntry/ExpMultiSelect.qml
        ui/Examples/DataEntry/ExpMultiCheckBox.qml
        ui/Examples/DataEntry/ExpDateTimePicker.qml
        ui/Examples/DataEntry/ExpDateTimePickerPanel.qml
        ui/Examples/DataEntry/ExpTextArea.qml
        ui/Examples/DataEntry/ExpColorPickerPanel.qml
        ui/Examples/DataEntry/ExpColorPicker.qml
        ui/Examples/DataEntry/ExpTransfer.qml
        ui/Examples/DataDisplay/ExpToolTip.qml
        ui/Examples/DataDisplay/ExpTourFocus.qml
        ui/Examples/DataDisplay/ExpTourStep.qml
        ui/Examples/DataDisplay/ExpTabView.qml
        ui/Examples/DataDisplay/ExpCollapse.qml
        ui/Examples/DataDisplay/ExpAvatar.qml
        ui/Examples/DataDisplay/ExpCard.qml
        ui/Examples/DataDisplay/ExpTimeline.qml
        ui/Examples/DataDisplay/ExpTag.qml
        ui/Examples/DataDisplay/ExpTableView.qml
        ui/Examples/DataDisplay/ExpBadge.qml
        ui/Examples/DataDisplay/ExpCarousel.qml
        ui/Examples/DataDisplay/ExpImage.qml
        ui/Examples/DataDisplay/ExpAnimatedImage.qml
        ui/Examples/DataDisplay/ExpImagePreview.qml
        ui/Examples/DataDisplay/ExpImagePreviewPanel.qml
        ui/Examples/DataDisplay/ExpEmpty.qml
        ui/Examples/DataDisplay/ExpQrCode.qml
        ui/Examples/DataDisplay/ExpCheckerBoard.qml
        ui/Examples/DataDisplay/ExpTreeView.qml
        ui/Examples/DataDisplay/ExpSegmented.qml
        ui/Examples/Navigation/ExpMenu.qml
        ui/Examples/Navigation/ExpContextMenu.qml
        ui/Examples/Navigation/ExpScrollBar.qml
        ui/Examples/Navigation/ExpPagination.qml
        ui/Examples/Navigation/ExpSteps.qml
        ui/Examples/Navigation/ExpBreadcrumb.qml
        ui/Examples/Layout/ExpDivider.qml
        ui/Examples/Layout/ExpSpace.qml
        ui/Examples/Layout/ExpGroupBox.qml
        ui/Examples/Layout/ExpSplitView.qml
        ui/Examples/Effect/ExpAcrylic.qml
        ui/Examples/Effect/ExpLiquidGlass.qml
        ui/Examples/Effect/ExpSwitchEffect.qml
        ui/Examples/Effect/ExpShadow.qml
        ui/Examples/Feedback/ExpWatermark.qml
        ui/Examples/Feedback/ExpDrawer.qml
        ui/Examples/Feedback/ExpMessage.qml
        ui/Examples/Feedback/ExpProgress.qml
        ui/Examples/Feedback/ExpNotification.qml
        ui/Examples/Feedback/ExpPopconfirm.qml
        ui/Examples/Feedback/ExpPopover.qml
        ui/Examples/Feedback/ExpModal.qml
        ui/Examples/Feedback/ExpSpin.qml
        ui/Examples/Utils/ExpAsyncHasher.qml
        ui/Examples/Utils/ExpRouter.qml
        ui/Examples/Theme/ExpTheme.qml
        ui/Examples/Functions/ExpApi.qml
        ui/Controls/CodeBox.qml
        ui/Controls/Description.qml
        ui/Controls/DocDescription.qml
        ui/Controls/CodeRunner.qml
        ui/Controls/ThemeToken.qml
        ui/Controls/UpdateDesc.qml
        ui/Controls/CommitHistory.qml
        ui/Controls/GradientFlowEffect.qml
        ui/Controls/MarkdownView.qml
        ui/Controls/markdown.js
        ui/Home/HomePage.qml
        ui/Home/AboutPage.qml
        ui/Home/SettingsPage.qml
        ui/Home/HistoryPage.qml
        ui/Home/CreatorPage.qml
        ui/Home/OverviewPage.qml
        ui/Home/Overview/OverviewCanvas.qml
        ui/Home/Overview/OverviewDataDisplayPreviews.qml
        ui/Home/Overview/OverviewDataEntryPreviews.qml
        ui/Home/Overview/OverviewEffectsAndUtilitiesPreviews.qml
        ui/Home/Overview/OverviewFeedbackPreviews.qml
        ui/Home/Overview/OverviewGeneralPreviews.qml
        ui/Home/Overview/OverviewLayoutNavigationPreviews.qml
        ui/Home/Overview/OverviewPreviews.qml
        ui/Home/Overview/OverviewSample.qml
        ui/Home/Overview/OverviewSection.qml
        ui/Home/Overview/OverviewThemeAndApiPreviews.qml
        ui/Global.qml
        ui/Gallery.qml
    SOURCES
        $<$<BOOL:${WIN32}>:${GALLERY_RC_FILE}>
        cpp/customtheme.h cpp/customtheme.cpp
        cpp/themeswitchitem.h cpp/themeswitchitem.cpp
        cpp/datagenerator.h cpp/datagenerator.cpp
        cpp/creator.h cpp/creator_p.h cpp/creator.cpp
        cpp/main.cpp
)

qt_add_resources(${PROJECT_NAME} "images"
    PREFIX "/Gallery"
    FILES
        images/huskarui_new_square.svg
        images/steps-avatar-0.png
        images/steps-avatar-1.png
        images/steps-avatar-2.png
        images/steps-avatar-3.png
        images/switch_effect1.jpg
        images/switch_effect2.jpg
)

# Changelog resources
set(CHANGELOG_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../changelogs")
file(GLOB CHANGELOG_MD_FILES CONFIGURE_DEPENDS "${CHANGELOG_DIR}/*.md")
list(SORT CHANGELOG_MD_FILES)

set(CHANGELOG_INDEX_ITEMS "")
foreach(changelog_file IN LISTS CHANGELOG_MD_FILES)
    get_filename_component(changelog_name "${changelog_file}" NAME)
    if(CHANGELOG_INDEX_ITEMS STREQUAL "")
        set(CHANGELOG_INDEX_ITEMS "\"${changelog_name}\"")
    else()
        set(CHANGELOG_INDEX_ITEMS "${CHANGELOG_INDEX_ITEMS}, \"${changelog_name}\"")
    endif()
endforeach()

set(CHANGELOG_INDEX_DIR "${CMAKE_CURRENT_BINARY_DIR}/changelogs")
file(MAKE_DIRECTORY "${CHANGELOG_INDEX_DIR}")
file(WRITE "${CHANGELOG_INDEX_DIR}/index.json" "{\"items\": [${CHANGELOG_INDEX_ITEMS}]}")

if(CHANGELOG_MD_FILES)
    qt_add_resources(${PROJECT_NAME} "changelogs"
        PREFIX "/changelogs"
        BASE "${CHANGELOG_DIR}"
        FILES ${CHANGELOG_MD_FILES}
    )
endif()

qt_add_resources(${PROJECT_NAME} "changelogs_index"
    PREFIX "/changelogs"
    BASE "${CHANGELOG_INDEX_DIR}"
    FILES "${CHANGELOG_INDEX_DIR}/index.json"
)

qt_add_shaders(${PROJECT_NAME} "shaders"
    PREFIX "/Gallery"
    FILES
        shaders/effect1.vert
        shaders/effect1.frag
        shaders/effect2.vert
        shaders/effect2.frag
)

set_target_properties(${PROJECT_NAME} PROPERTIES
    MACOSX_BUNDLE_GUI_IDENTIFIER huskarui.com
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE  #VSCode 打印需要屏蔽此属性
)

# Configure Android_OpenSSL
if(ANDROID)
    include(FetchContent)
    FetchContent_Declare(
      android_openssl
      DOWNLOAD_EXTRACT_TIMESTAMP true
      URL https://github.com/KDAB/android_openssl/archive/refs/heads/master.zip
#      URL_HASH MD5=c97d6ad774fab16be63b0ab40f78d945 #optional
    )
    FetchContent_MakeAvailable(android_openssl)
    include(${android_openssl_SOURCE_DIR}/android_openssl.cmake)
    add_android_openssl_libraries(${PROJECT_NAME})
endif()

target_include_directories(${PROJECT_NAME} PRIVATE
    cpp
)

target_link_libraries(${PROJECT_NAME} PRIVATE
    Qt6::Quick
    HuskarUIBasic
    $<$<BOOL:${BUILD_HUSKARUI_STATIC_LIBRARY}>:HuskarUIImplPlugin>
    $<$<BOOL:${BUILD_HUSKARUI_STATIC_LIBRARY}>:HuskarUIBasicPlugin>
)

# from build output import <HuskarUI.Basic>
if(NOT HUSKARUI_PLUGIN_OUTPUT_DIRECTORY)
    set(QML_IMPORT_PATH ${CMAKE_BINARY_DIR}/HuskarUI/qml CACHE STRING "" FORCE)
else()
    set(QML_IMPORT_PATH ${HUSKARUI_PLUGIN_OUTPUT_DIRECTORY}/HuskarUI/qml CACHE STRING "" FORCE)
endif()
target_compile_definitions(${PROJECT_NAME} PRIVATE HUSKARUI_IMPORT_PATH="${QML_IMPORT_PATH}")

if(BUILD_HUSKARUI_STATIC_LIBRARY)
    target_compile_definitions(${PROJECT_NAME} PRIVATE BUILD_HUSKARUI_STATIC_LIBRARY)
endif()

# Deploy Script
if(CMAKE_BUILD_TYPE MATCHES "Release")
    if(APPLE)
        find_program(QT_DEPLOY_QT NAMES macdeployqt)
        set(QT_DEPLOY_ARGS
            ${CMAKE_CURRENT_SOURCE_DIR}/../package/${PROJECT_NAME}.app
            -qmldir=${CMAKE_CURRENT_SOURCE_DIR}
        )
        add_custom_target(Script-DeployRelease
                COMMAND ${CMAKE_COMMAND} -E remove_directory ${CMAKE_CURRENT_SOURCE_DIR}/../package
                COMMAND ${CMAKE_COMMAND} -E copy_directory ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/${PROJECT_NAME}.app
                    ${CMAKE_CURRENT_SOURCE_DIR}/../package/${PROJECT_NAME}.app
                COMMAND ${QT_DEPLOY_QT} ${QT_DEPLOY_ARGS}
                COMMENT "MacOs Deploying Qt Dependencies After Build........."
                SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/CMakeLists.txt
                WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
        )
        add_dependencies(Script-DeployRelease ${PROJECT_NAME})
    endif()
    if(WIN32)
        find_program(QT_DEPLOY_QT NAMES windeployqt)
        set(QT_DEPLOY_ARGS
            ${CMAKE_CURRENT_SOURCE_DIR}/../package/${PROJECT_NAME}.exe
            --qmldir=${CMAKE_CURRENT_SOURCE_DIR}
            --plugindir=${CMAKE_CURRENT_SOURCE_DIR}/../package/plugins
            --no-opengl-sw
            --no-widgets
            --no-quickcontrols2windowsstyleimpl
            --no-quickcontrols2fusion
            --no-quickcontrols2fusionstyleimpl
            --no-quickcontrols2material
            --no-quickcontrols2materialstyleimpl
            --no-quickcontrols2universal
            --no-quickcontrols2universalstyleimpl
            --no-quickcontrols2imagine
            --no-quickcontrols2imaginestyleimpl
            --no-translations
            --compiler-runtime
        )
        add_custom_target(Script-DeployRelease
                COMMAND ${CMAKE_COMMAND} -E remove_directory ${CMAKE_CURRENT_SOURCE_DIR}/../package
                COMMAND ${CMAKE_COMMAND} -E copy_directory ${CMAKE_RUNTIME_OUTPUT_DIRECTORY} ${CMAKE_CURRENT_SOURCE_DIR}/../package
                COMMAND ${CMAKE_COMMAND} -E rm -f "${CMAKE_CURRENT_SOURCE_DIR}/../package/${PROJECT_NAME}.qmltypes"
                COMMAND ${CMAKE_COMMAND} -E rm -f "${CMAKE_CURRENT_SOURCE_DIR}/../package/${PROJECT_NAME}_qml_module_dir_map.qrc"
                COMMAND ${CMAKE_COMMAND} -E rm -f "${CMAKE_CURRENT_SOURCE_DIR}/../package/qmldir"
                COMMAND ${CMAKE_COMMAND} -E copy ${Qt6_DIR}/../../../bin/HuskarUIImpl.dll ${CMAKE_CURRENT_SOURCE_DIR}/../package
                COMMAND ${CMAKE_COMMAND} -E copy ${Qt6_DIR}/../../../bin/HuskarUIBasic.dll ${CMAKE_CURRENT_SOURCE_DIR}/../package
                COMMAND ${QT_DEPLOY_QT} ${QT_DEPLOY_ARGS}
                COMMENT "Windows Deploying Qt Dependencies After Build........."
                SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/CMakeLists.txt
                WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
        )
        add_dependencies(Script-DeployRelease ${PROJECT_NAME})
    endif()
endif()
