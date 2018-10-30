### Docker deployment

-	Install Docker: https://store.docker.com/search?offering=community&type=edition or using a [package manager](https://docs.docker.com/install/linux/docker-ce/debian/)

-	If necessary run docker as [root](https://docs.docker.com/install/linux/linux-postinstall/#manage-docker-as-a-non-root-user)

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
