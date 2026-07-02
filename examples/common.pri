TEMPLATE     = app
CONFIG      += qt warn_on thread release
UI_DIR       = tmp
MOC_DIR      = tmp
OBJECTS_DIR  = tmp

DESTDIR      = ../bin

unix:!macx: LIBS += -L$$PWD/qwt3dLib/lib/unix/ -lqwtplot3d -lz -lGLU

INCLUDEPATH += $$PWD/qwt3dLib/include
DEPENDPATH += $$PWD/qwt3dLib/include

unix:!macx: PRE_TARGETDEPS += $$PWD/qwt3dLib/lib/unix/libqwtplot3d.a

linux-g++:QMAKE_CXXFLAGS += -fno-exceptions

CONFIG(debug, debug|release) {
  DESTDIR = ../bin/debug
} else {
  DESTDIR = ../bin/release
}

# Choose +/- on the following line to show/hide debug output relating to library branch code
DEFINES -= QT_NO_DEBUG_OUTPUT

win32 {
  win32-g++ {
    LIBS += ../../lib/qwtplot3d.dll
  } else {
    LIBS += ../../lib/qwtplot3d.lib
    TEMPLATE  = vcapp
    CONFIG(debug, debug|release) {
      QMAKE_LFLAGS += /NODEFAULTLIB:msvcrt
    }
  }
  DEFINES  += QT_DLL QWT3D_DLL
  RC_FILE = ../icon.rc
}

MYVERSION = $$[QMAKE_VERSION]
ISQT4 = $$find(MYVERSION, ^[2-9])

!isEmpty( ISQT4 ) {
  RESOURCES     = ../images.qrc
  QT += opengl
}

isEmpty( ISQT4 ) {
  CONFIG += opengl
}
