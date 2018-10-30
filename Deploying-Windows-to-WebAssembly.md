### Docker deployment

-	Install Docker: https://download.docker.com/win/stable/Docker%20for%20Windows%20Installer.exe

-	[Share](https://docs.docker.com/docker-for-windows/#shared-drives) the drive containing your **GOPATH** with docker

-	Pull the target image

```
docker pull therecipe/qt:wasm
```

-	Deploy your application

```
qtdeploy -docker build wasm
```

You should find your deployed application inside the `deploy` subfolder.

### Regular deployment (self-compiled)

TODO
