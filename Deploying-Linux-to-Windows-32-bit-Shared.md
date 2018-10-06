### Docker deployment

-	**optional:** Install [Wine](https://www.winehq.org) if you want to test your Windows application on Linux

-	Install Docker: https://store.docker.com/search?offering=community&type=edition or using a [package manager](https://docs.docker.com/install/linux/docker-ce/debian/)

-	If necessary run docker as [root](https://docs.docker.com/install/linux/linux-postinstall/#manage-docker-as-a-non-root-user)

-	Pull the target image

```
docker pull therecipe/qt:windows_32_shared`
```

-	Deploy your application

```
qtdeploy -docker build windows_32_shared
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
sudo apt-get --no-install-recommends -qq -y install mxe-i686-w64-mingw32.shared-qt3d mxe-i686-w64-mingw32.shared-qtactiveqt mxe-i686-w64-mingw32.shared-qtbase mxe-i686-w64-mingw32.shared-qtcanvas3d mxe-i686-w64-mingw32.shared-qtcharts mxe-i686-w64-mingw32.shared-qtconnectivity mxe-i686-w64-mingw32.shared-qtdatavis3d mxe-i686-w64-mingw32.shared-qtdeclarative mxe-i686-w64-mingw32.shared-qtgamepad mxe-i686-w64-mingw32.shared-qtgraphicaleffects mxe-i686-w64-mingw32.shared-qtimageformats mxe-i686-w64-mingw32.shared-qtlocation mxe-i686-w64-mingw32.shared-qtmultimedia mxe-i686-w64-mingw32.shared-qtofficeopenxml mxe-i686-w64-mingw32.shared-qtpurchasing mxe-i686-w64-mingw32.shared-qtquickcontrols mxe-i686-w64-mingw32.shared-qtquickcontrols2 mxe-i686-w64-mingw32.shared-qtscript mxe-i686-w64-mingw32.shared-qtscxml mxe-i686-w64-mingw32.shared-qtsensors mxe-i686-w64-mingw32.shared-qtserialbus mxe-i686-w64-mingw32.shared-qtserialport mxe-i686-w64-mingw32.shared-qtservice mxe-i686-w64-mingw32.shared-qtsvg mxe-i686-w64-mingw32.shared-qtsystems mxe-i686-w64-mingw32.shared-qttools mxe-i686-w64-mingw32.shared-qttranslations mxe-i686-w64-mingw32.shared-qtvirtualkeyboard mxe-i686-w64-mingw32.shared-qtwebchannel mxe-i686-w64-mingw32.shared-qtwebkit mxe-i686-w64-mingw32.shared-qtwebsockets mxe-i686-w64-mingw32.shared-qtwinextras mxe-i686-w64-mingw32.shared-qtxlsxwriter mxe-i686-w64-mingw32.shared-qtxmlpatterns
```

-	Export the environment variable `QT_API=5.8.0`
-	Export the environment variable `QT_MXE=true` and `QT_MXE_ARCH=386`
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
