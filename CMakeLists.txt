cmake_minimum_required(VERSION 3.21)

project(QtCBM VERSION 0.1 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 6.12 REQUIRED COMPONENTS Core Gui Widgets)
qt_standard_project_setup()

qt_add_executable(QtCBM
    main.cpp
    filewindow.cpp
    filewindow.h
    filewindow.ui
    settingsdialog.cpp
    settingsdialog.h
    settingsdialog.ui
    aboutdialog.cpp
    aboutdialog.h
    aboutdialog.ui
    detailsinfodialog.cpp
    detailsinfodialog.h
    detailsinfodialog.ui
    cbmroutines.cpp
    cbmroutines.h
    selectd64filesdialog.cpp
    selectd64filesdialog.h
    selectd64filesdialog.ui
    diskimage/diskimage.c
    diskimage/diskimage.h
    QtCBM.qrc
)

target_include_directories(QtCBM PRIVATE diskimage)
target_link_libraries(QtCBM PRIVATE Qt6::Core Qt6::Gui Qt6::Widgets)

set_target_properties(QtCBM PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE_BUNDLE_NAME "QtCBM"
    MACOSX_BUNDLE_GUI_IDENTIFIER "net.mvgrafx.QtCBM"
)

if(APPLE)
    set_source_files_properties(QtCBM.icns PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
    target_sources(QtCBM PRIVATE QtCBM.icns)
    set_target_properties(QtCBM PROPERTIES MACOSX_BUNDLE_ICON_FILE QtCBM.icns)

    # Bundle the Qt frameworks and plugins so the app does not depend on the
    # Qt installation path recorded when it was built.
    get_filename_component(QT_INSTALL_PREFIX "${Qt6_DIR}/../../.." ABSOLUTE)
    find_program(QT_MACDEPLOYQT macdeployqt HINTS "${QT_INSTALL_PREFIX}/bin" REQUIRED)
    add_custom_command(TARGET QtCBM POST_BUILD
        COMMAND "${QT_MACDEPLOYQT}" "$<TARGET_BUNDLE_DIR:QtCBM>"
        COMMENT "Deploying Qt frameworks into QtCBM.app"
        VERBATIM
    )
endif()

if(WIN32)
    target_sources(QtCBM PRIVATE QtCBM.rc)
endif()
