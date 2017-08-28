Before installing this binding, you have to [install Qt](#installing-qt) first. If Qt already installed on your system, you can skip to [installing this binding](#installing-binding) on your macOS system.

Installing Qt
---

There are two ways for installing Qt on macOS, using official installer (with iOS and Android support) or using package manager.

### Official Installer

1. Download Qt installer from [official website](https://www.qt.io/download/).
2. Run the installer. Depending on Qt version that you use, you might need to change `QT_VERSION` and `QT_DIR` on your environment variables.
3. Install [Xcode](https://developer.apple.com/xcode/).

Once finished, you can start [installing this binding](#installing-binding) on your system.

### HomeBrew

1. Install [Xcode](https://developer.apple.com/xcode/) and [HomeBrew](https://brew.sh/).
2. Install Qt5 :

   ```
   brew install qt5
   ```

3. Export environment variable `QT_HOMEBREW=true`.

Once finished, you can start [installing this binding](#installing-binding) on your system. Do note if you deploy your app using `QT_HOMEBREW=true`, your app might not be able to deployed on other platform.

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