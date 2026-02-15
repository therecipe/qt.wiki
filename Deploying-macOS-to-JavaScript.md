### Docker deployment

-	Install Docker: https://desktop.docker.com/mac/main/amd64/Docker.dmg

-	[Share](https://docs.docker.com/docker-for-mac/#file-sharing) your **GOPATH** with docker if it isn't located in some subfolder below `/Users/`, `/Volumes/`, `/private/` or `/tmp/`.

-	Pull the target image

```
docker pull therecipe/qt:js
```

-	Deploy your application

```
qtdeploy -docker build js
```

You should find your deployed application inside the `deploy` subfolder.

### Regular deployment (self-compiled)

TODO
