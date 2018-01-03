Before installing this binding, you have to [install Qt](#installing-qt) first. If Qt already installed on your system, you can skip to [installing this binding](#installing-binding) on your Windows system.

Installing Qt
---

There are two ways for installing Qt on Windows, using official installer (with Android support) or using MSYS2.

### Official Installer

1. Download Qt installer from [official website](https://www.qt.io/download/).
2. Run the installer. Depending on Qt version that you use, you might need to change `QT_VERSION` and `QT_DIR` on your environment variables.
3. Add the directory that contains `gcc` to your **PATH**. It might look like  `C:\Qt\Qt5.8.0\Tools\mingw530_32\bin` or similar.

Once finished, you can start [installing this binding](#installing-binding) on your system.

### MSYS2

MSYS2 is a software distro and building platform for Windows featuring Pacman package manager which provide easy installation for packages. It brings many powerful features such as dependency resolution and simple complete system upgrades, as well as straight-forward package building.

1. Install MSYS2 from [official website](https://msys2.github.io/).
2. Open MSYS2 shell, preferably the 64-bit version.
3. Update the package database and core packages with :

   ```
   pacman -Syu
   ```

   If needed, close the shell, run it again from Start menu, then update the rest of packages with: 

   ```
   pacman -Su
   ```

4. Install Qt

   Command for installing Qt is varied depending on your deployment target :

   * To deploy dynamically linked 32-bit applications :
   
     ```
     pacman -S mingw-w64-i686-qt-creator mingw-w64-i686-qt5
     ```

   * To deploy dynamically linked 64-bit applications :
   
     ```
     pacman -S mingw-w64-x86_64-qt-creator mingw-w64-x86_64-qt5
     ```

   * To deploy statically linked 32-bit applications :
   
     ```
     pacman -S mingw-w64-i686-qt-creator mingw-w64-i686-qt5-static
     ```

   * To deploy statically linked 64-bit applications :
   
     ```
     pacman -S mingw-w64-x86_64-qt-creator mingw-w64-x86_64-qt5-static
     ```

5. Export environment variable `QT_MSYS2=true`. If you're using qt5-static, also export `QT_MSYS2_STATIC=true`.

Once finished, you can start [installing this binding](#installing-binding) on your system. For more details on how to use MSYS2, check its [wiki](https://github.com/msys2/msys2/wiki).

Installing Binding
---

1. Install this binding by running :

   ```
   go get -u -v github.com/therecipe/qt/cmd/...
   ```

2. Run the setup :

   ```
   $GOPATH/bin/qtsetup
   ```

Now you can [[get started|Getting Started]] or read [[tools|Available Tools]] usage instructions.