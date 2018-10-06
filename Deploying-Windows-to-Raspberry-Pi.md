### Docker deployment

-	Install Docker: https://download.docker.com/win/stable/Docker%20for%20Windows%20Installer.exe

-	[Share](https://docs.docker.com/docker-for-windows/#shared-drives) the drive containing your **GOPATH** with docker

-	Pull the target image

```
docker pull therecipe/qt:rpi1`
```

or

```
docker pull therecipe/qt:rpi2`
```

or

```
docker pull therecipe/qt:rpi3`
```

-	Deploy your application

```
qtdeploy -docker build rpi1
```

or

```
qtdeploy -docker build rpi2
```

or

```
qtdeploy -docker build rpi3
```

You should find your deployed application inside the `deploy` subfolder.

Please use the `*.sh` file to start your application.
