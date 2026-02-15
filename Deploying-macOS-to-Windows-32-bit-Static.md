### Docker deployment

-	**optional:** Install [Wine](https://www.winehq.org) if you want to test your Windows application on macOS

-	Install Docker: https://desktop.docker.com/mac/main/amd64/Docker.dmg

-	[Share](https://docs.docker.com/docker-for-mac/#file-sharing) your **GOPATH** with docker if it isn't located in some subfolder below `/Users/`, `/Volumes/`, `/private/` or `/tmp/`.

-	Pull the target image

```
docker pull therecipe/qt:windows_32_static
```

-	Deploy your application

```
qtdeploy -docker build windows_32_static
```

You should find your deployed application inside the `deploy` subfolder.

### MXE deployment under macOS (self-compiled)

TODO
