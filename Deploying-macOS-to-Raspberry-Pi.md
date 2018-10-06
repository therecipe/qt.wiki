### Docker deployment

-	Install Docker: https://download.docker.com/mac/stable/Docker.dmg

-	[Share](https://docs.docker.com/docker-for-mac/#file-sharing) your **GOPATH** with docker if it isn't located in some subfolder below `/Users/`, `/Volumes/`, `/private/` or `/tmp/`.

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
