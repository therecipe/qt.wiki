### Regular deployment

-	Install the \[[official version of Qt|Installation-on-Linux#official-version-with-android-support]]

-	Deploy your application

```
qtdeploy build desktop
```

You should find your deployed application inside the `deploy` subfolder.

Please use the `*.sh` file to start your application.

### PkgConfig deployment

-	Install \[[your system package managers version version of Qt|Installation-on-Linux#your-system-package-managers-version-without-android-support]]

-	Deploy your application

```
qtdeploy build desktop
```

You should find your deployed application inside the `deploy` subfolder.

### Docker deployment

-	Install Docker: https://store.docker.com/search?offering=community&type=edition or using a [package manager](https://docs.docker.com/install/linux/docker-ce/debian/)

-	If necessary run docker as [root](https://docs.docker.com/install/linux/linux-postinstall/#manage-docker-as-a-non-root-user)

-	Pull the target image

```
docker pull therecipe/qt:linux
```

-	Deploy your application

```
qtdeploy -docker build linux
```

You should find your deployed application inside the `deploy` subfolder.

Please use the `*.sh` file to start your application.
