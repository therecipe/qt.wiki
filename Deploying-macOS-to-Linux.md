### Docker deployment

-	Install Docker: https://desktop.docker.com/mac/main/amd64/Docker.dmg

-	[Share](https://docs.docker.com/docker-for-mac/#file-sharing) your **GOPATH** with docker if it isn't located in some subfolder below `/Users/`, `/Volumes/`, `/private/` or `/tmp/`.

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
