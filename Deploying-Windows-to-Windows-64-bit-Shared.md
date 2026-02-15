### Docker deployment

-	Install Docker: https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe

-	[Share](https://docs.docker.com/docker-for-windows/#shared-drives) the drive containing your **GOPATH** with docker

-	Pull the target image

```
docker pull therecipe/qt:windows_64_shared
```

-	Deploy your application

```
qtdeploy -docker build windows_64_shared
```

You should find your deployed application inside the `deploy` subfolder.

### MSYS2 deployment

-	Install the \[[MSYS2 version of Qt|Installation-on-Windows#msys2-version-without-android-support]]

-	Export the environment variable `QT_MSYS2_ARCH=amd64`

-	Deploy your application

```
qtdeploy build desktop
```

You should find your deployed application inside the `deploy` subfolder.
