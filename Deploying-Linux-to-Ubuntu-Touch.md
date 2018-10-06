### Docker deployment

-	Install Docker: https://store.docker.com/search?offering=community&type=edition or using a [package manager](https://docs.docker.com/install/linux/docker-ce/debian/)

-	If necessary run docker as [root](https://docs.docker.com/install/linux/linux-postinstall/#manage-docker-as-a-non-root-user)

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
