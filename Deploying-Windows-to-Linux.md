### Docker deployment

-	Install Docker: https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe

-	[Share](https://docs.docker.com/docker-for-windows/#shared-drives) the drive containing your **GOPATH** with docker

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
