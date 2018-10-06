### Docker deployment

-	**optional:** Install [Wine](https://www.winehq.org) if you want to test your Windows application on Linux

-	Install Docker: https://store.docker.com/search?offering=community&type=edition or using a [package manager](https://docs.docker.com/install/linux/docker-ce/debian/)

-	If necessary run docker as [root](https://docs.docker.com/install/linux/linux-postinstall/#manage-docker-as-a-non-root-user)

-	Pull the target image

```
docker pull therecipe/qt:windows_32_static`
```

-	Deploy your application

```
qtdeploy -docker build windows_32_static
```

You should find your deployed application inside the `deploy` subfolder.

### MXE deployment under Debian/Ubuntu (pre-built)

-	Install [Wine](https://www.winehq.org) if you want to test your Windows application on Linux

```
sudo apt-get -y install wine
```

-	Add MXE to your local repository

```
echo "deb http://pkg.mxe.cc/repos/apt/debian wheezy main" | sudo tee --append /etc/apt/sources.list.d/mxeapt.list > /dev/null
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys D43A795B73B16ABE9643FE1AFD8FFF16DB45C6AB
sudo apt-get update
```

-	Install MXE's version of Qt

```
sudo apt-get --no-install-recommends -qq -y install mxe-i686-w64-mingw32.static-qt3d mxe-i686-w64-mingw32.static-qtactiveqt mxe-i686-w64-mingw32.static-qtbase mxe-i686-w64-mingw32.static-qtcanvas3d mxe-i686-w64-mingw32.static-qtcharts mxe-i686-w64-mingw32.static-qtconnectivity mxe-i686-w64-mingw32.static-qtdatavis3d mxe-i686-w64-mingw32.static-qtdeclarative mxe-i686-w64-mingw32.static-qtgamepad mxe-i686-w64-mingw32.static-qtgraphicaleffects mxe-i686-w64-mingw32.static-qtimageformats mxe-i686-w64-mingw32.static-qtlocation mxe-i686-w64-mingw32.static-qtmultimedia mxe-i686-w64-mingw32.static-qtofficeopenxml mxe-i686-w64-mingw32.static-qtpurchasing mxe-i686-w64-mingw32.static-qtquickcontrols mxe-i686-w64-mingw32.static-qtquickcontrols2 mxe-i686-w64-mingw32.static-qtscript mxe-i686-w64-mingw32.static-qtscxml mxe-i686-w64-mingw32.static-qtsensors mxe-i686-w64-mingw32.static-qtserialbus mxe-i686-w64-mingw32.static-qtserialport mxe-i686-w64-mingw32.static-qtservice mxe-i686-w64-mingw32.static-qtsvg mxe-i686-w64-mingw32.static-qtsystems mxe-i686-w64-mingw32.static-qttools mxe-i686-w64-mingw32.static-qttranslations mxe-i686-w64-mingw32.static-qtvirtualkeyboard mxe-i686-w64-mingw32.static-qtwebchannel mxe-i686-w64-mingw32.static-qtwebsockets mxe-i686-w64-mingw32.static-qtwinextras mxe-i686-w64-mingw32.static-qtxlsxwriter mxe-i686-w64-mingw32.static-qtxmlpatterns
```

-	Export the environment variable `QT_API=5.8.0`
-	Export the environment variable `QT_MXE=true`, `QT_MXE_ARCH=386` and `QT_MXE_STATIC=true`
-	If you haven't already, run the setup for windows

```
qtsetup full windows
```

-	Deploy your app

```
qtdeploy build windows
```

You should find your deployed application inside the `deploy` subfolder.

### MXE deployment under Debian/Ubuntu (self-compiled)

TODO
