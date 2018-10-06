### Official version (with iOS/Android support)

-	Install Qt; you can also define a custom location with **QT_DIR**

	-	online installer: https://download.qt.io/official_releases/online_installers/qt-unified-mac-x64-online.dmg

	-	offline installer: https://download.qt.io/official_releases/qt/5.11/5.11.1/qt-opensource-mac-x64-5.11.1.dmg

	-	**optional:** install the experimental webkit module: https://github.com/annulen/webkit/releases/download/qtwebkit-5.212.0-alpha2/qtwebkit-5.212.0_alpha2-qt59-darwin-x64.tar.xz, extract it's content inside `$HOME\Qt\5.11.1\clang_64` (or similar) and export **QT_WEBKIT=true**

-	Install Go: https://golang.org/doc/install?download=go1.11.1.darwin-amd64.pkg

-	Install Xcode: https://itunes.apple.com/us/app/xcode/id497799835

-	Clone the repo: `go get -v github.com/therecipe/qt/cmd/...`

-	Run the setup: `$GOPATH/bin/qtsetup`

---

### HomeBrew version (without iOS/Android support)

-	Install [HomeBrew](https://brew.sh/) and export **QT_HOMEBREW=true**

-	Install Qt: `brew install qt`

-	Install Go: https://golang.org/doc/install?download=go1.11.1.darwin-amd64.pkg

-	Install Xcode: https://itunes.apple.com/us/app/xcode/id497799835

-	Clone the repo: `go get -v github.com/therecipe/qt/cmd/...`

-	Run the setup: `$GOPATH/bin/qtsetup`

---

Now that you are done with the installation you can start reading the \[[usage instructions|Available Tools]] and build the \[[examples|Getting Started]].
