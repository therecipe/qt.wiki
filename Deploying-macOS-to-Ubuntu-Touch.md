### Docker deployment

-	Install Docker: https://download.docker.com/mac/stable/Docker.dmg

-	[Share](https://docs.docker.com/docker-for-mac/#file-sharing) your **GOPATH** with docker if it isn't located in some subfolder below `/Users/`, `/Volumes/`, `/private/` or `/tmp/`.

-	Pull the target image

```
docker pull therecipe/qt:ubports_arm_vivid`
```

or

```
docker pull therecipe/qt:ubports_64_vivid`
```

or

```
docker pull therecipe/qt:ubports_arm_xenial`
```

or

```
docker pull therecipe/qt:ubports_64_xenial`
```

-	Deploy your application

```
qtdeploy -docker build ubports_arm_vivid
```

or

```
qtdeploy -docker build ubports_64_vivid
```

or

```
qtdeploy -docker build ubports_arm_xenial
```

or

```
qtdeploy -docker build ubports_64_xenial
```

You should find your deployed application inside the `deploy` subfolder.
