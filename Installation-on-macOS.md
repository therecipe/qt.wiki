-	Install Go: https://golang.org/doc/install?download=go1.10.1.darwin-amd64.pkg

-	Install [Xcode](https://developer.apple.com/xcode/)

-	Clone the repo: `go get -u -v github.com/therecipe/qt/cmd/...`

---

### Official Version (with iOS/Android support)

-	Install Qt; you can also define a custom location with **QT_DIR**

	-	online installer: https://download.qt.io/official_releases/online_installers/qt-unified-mac-x64-online.dmg

	-	offline installer: https://download.qt.io/official_releases/qt/5.10/5.10.0/qt-opensource-mac-x64-5.10.0.dmg

### HomeBrew Version (without iOS/Android support)

-	Install [HomeBrew](https://brew.sh/) and export **QT_HOMEBREW=true**

-	Install Qt: `brew install qt5`

---

-	Run the setup: `$GOPATH/bin/qtsetup`

Now that you are done with the installation, you can start reading the \[[usage instructions|Available Tools]] and build the \[[examples|Getting Started]].
