Before installing this binding, you have to [install Qt](#installing-qt) first. If Qt already installed on your system, you can skip to [installing this binding](#installing-binding) on your Linux system.

Installing Qt
---

There are two ways for installing Qt on Linux, using [official installer](#official-installer) (with Android support) or using [package manager](#package-manager).

### Official Installer

1. Download Qt installer from [official website](https://www.qt.io/download/).
2. Run the installer. Depending on Qt version that you use, you might need to change `QT_VERSION` and `QT_DIR` on your environment variables.
3. Install g++ >= 5 and OpenGL dependencies. This might varied depending on your distros :

   * Debian/Ubuntu (apt-get)

     ```
     sudo apt-get -y install build-essential libgl1-mesa-dev libpulse-dev
     ```

   * Fedora/RHEL/CentOS (yum)

     ```
     sudo yum -y groupinstall "C Development Tools and Libraries"
     sudo yum -y install mesa-libGL-devel
     ```

   * openSUSE (zypper)

     ```
     sudo zypper -n install -t pattern devel_basis
     ```

Once finished, you can start [installing this binding](#installing-binding) on your system.

### Package Manager

1. Install the Qt5 dev package using your systems package manager.
2. Install g++ >= 5 and OpenGL dependencies. This might varied depending on your distros :

   * Debian/Ubuntu (apt-get)

     ```
     sudo apt-get -y install build-essential libgl1-mesa-dev libpulse-dev
     ```

   * Fedora/RHEL/CentOS (yum)

     ```
     sudo yum -y groupinstall "C Development Tools and Libraries"
     sudo yum -y install mesa-libGL-devel
     ```

   * openSUSE (zypper)

     ```
     sudo zypper -n install -t pattern devel_basis
     ```
3. Export environment variable `QT_PKG_CONFIG=true`.

Once finished, you can start [installing this binding](#installing-binding) on your system.

Do note if you deploy your app using `QT_PKG_CONFIG=true`, your app might not be able to deployed on other platform and it might be not deployed correctly on other Linux distros. However, at the moment it's the only way to make your app looks native in Linux. For more details, check [[FAQ|FAQ#why-my-app-doesnt-look-native-in-linux-]].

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