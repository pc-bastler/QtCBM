QT += core gui widgets

TARGET = QtCBM
TEMPLATE = app
CONFIG += c++17

SOURCES += \
    main.cpp \
    filewindow.cpp \
    settingsdialog.cpp \
    aboutdialog.cpp \
    detailsinfodialog.cpp \
    cbmroutines.cpp \
    selectd64filesdialog.cpp \
    diskimage/diskimage.c

HEADERS += \
    filewindow.h \
    settingsdialog.h \
    aboutdialog.h \
    detailsinfodialog.h \
    cbmroutines.h \
    selectd64filesdialog.h \
    diskimage/diskimage.h \
    version.h

FORMS += \
    filewindow.ui \
    settingsdialog.ui \
    aboutdialog.ui \
    detailsinfodialog.ui \
    selectd64filesdialog.ui

INCLUDEPATH += diskimage

ICON = QtCBM.icns
RESOURCES += QtCBM.qrc
RC_ICONS = QtCBM.ico

macx {
    OPENCBM_BIN_UTILS.files = bundle/bin
    OPENCBM_BIN_UTILS.path = Contents/MacOS
    OPENCBM_PLUGINS.files = bundle/plugins
    OPENCBM_PLUGINS.path = Contents/MacOS

    QMAKE_BUNDLE_DATA += OPENCBM_BIN_UTILS
    QMAKE_BUNDLE_DATA += OPENCBM_PLUGINS
}
