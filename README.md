QtCBM
=====

GUI Frontend for the CBM utils

This project is intended as a modern replacement for the GUI4CBM4WIN tool that ships with the CBM utils.
It features a modern looking UI and a progress bar for copying disk images.

Building
--------

The project uses CMake and requires Qt 6.12 or newer with the Core, Gui, and Widgets modules.

### macOS

With Qt installed at `~/Qt/6.12.0/macos`, configure and build the app bundle with:

```sh
cmake -S . -B build -DCMAKE_PREFIX_PATH="$HOME/Qt/6.12.0/macos" -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

The app bundle is created at `build/QtCBM.app`. The build runs `macdeployqt` to place the required Qt frameworks and plugins in the bundle.

If Qt is installed elsewhere, replace the `CMAKE_PREFIX_PATH` value with the path to that Qt installation.

### Windows and Linux

Make sure CMake and a C++17 compiler are installed, then configure with the Qt installation prefix and build:

```sh
cmake -S . -B build -DCMAKE_PREFIX_PATH="/path/to/Qt/6.12.0/<platform>" -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

On Windows, use a Qt kit that matches the selected compiler and architecture. On macOS, `macdeployqt` must be available in the selected Qt installation's `bin` directory.
