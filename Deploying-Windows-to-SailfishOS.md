### Docker deployment

-	Install Docker: https://download.docker.com/win/stable/Docker%20for%20Windows%20Installer.exe

-	[Share](https://docs.docker.com/docker-for-windows/#shared-drives) the drive containing your **GOPATH** with docker

-	Pull the target image

```
docker pull therecipe/qt:sailfish
```

-	Deploy your application

```
qtdeploy -docker build sailfish
```

or

```
qtdeploy -docker build sailfish-emulator
```

You should find your deployed application inside the `deploy` subfolder.

### Regular deployment

-	Install the \[[official version of Qt (<= 5.7.x)|Installation-on-Windows#official-version-with-android-support]]

-	Export the environment variable `QT_VERSION=5.7.x`

-	Install VirtualBox: https://download.virtualbox.org/virtualbox/5.2.18/VirtualBox-5.2.18-124319-Win.exe

If you have to, you can also define a custom location with **VIRTUALBOX_DIR**

-	Install the SailfishOS SDK: https://releases.sailfishos.org/sdk/installers/1807/SailfishOSSDK-Beta-1807-Qt5-windows-offline.exe

If you have to, you can also define a custom location with **SAILFISH_DIR**

-	If you haven't already, run the setup for sailfish

```
qtsetup full sailfish && qtsetup full sailfish-emulator
```

-	Deploy your application

```
qtdeploy build sailfish
```

or

```
qtdeploy build sailfish-emulator
```

You should find your deployed application inside the `deploy` subfolder.
