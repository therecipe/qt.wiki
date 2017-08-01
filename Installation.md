Before using this binding, you have to install it. There are two installation methods available, [minimal installation](#minimal-installation) and [regular installation](#regular-installation).

Minimal Installation
---

This method doesn't require you to install Qt on your system, but instead it use pre-built [docker images](https://hub.docker.com/r/therecipe/qt/tags). These images contain Go 1.8.3, Qt 5.8.0 and all dependencies that may be necessary to deploy to your target. You can look into the Dockerfiles that are used to create these images [here](https://github.com/therecipe/qt/blob/master/internal/docker). 

The advantages of this method are :

- Easier to get started than regular installation.
- Easy to switch deployment target.
- Because this method using docker images, you can easily integrate this package with your CI or CD plan using `qtdeploy -docker build ...`

Steps for minimal installation are :

1. Install Docker through your package manager or from [official site](https://store.docker.com/search?type=edition&offering=community).
2. Pull docker image for your deployment target. For example if you want to use Linux, you have to run :

   ```
   docker pull therecipe/qt:linux
   ```

3. Share your `GOPATH` with `docker` if needed (for example on macOS).
4. Install this binding by running :

   ```
   go get -u -v github.com/therecipe/qt/cmd/...
   ```

5. Run the setup with `-docker` flag :

   ```
   $GOPATH/bin/qtsetup -docker
   ```

Now you can get started or read [[tools|Available Tools]] usage instructions.

Regular Installation
---

There are some case where you want to use regular installation instead minimal installation :

- You want to use the latest version of Qt.
- You want to build applications for macOS or iOS.

Installation will use some environment variables :

| Variable     | Default                        | Type   | Note                                                         |
|:------------:|:------------------------------:|:------:|:------------------------------------------------------------:|
| QT_VERSION   | 5.8.0                          | string | change it if you use another version of Qt                   |
| QT_DIR       | $HOME/Qt5.8.0 or C:\Qt\Qt5.8.0 | string | change it if you use another version of Qt                   |
| QT_STUB      | false                          | bool   | is set to `true` during minimal installation                 |
| QT_DEBUG     | false                          | bool   | set to `true` if you want to print function names at runtime |
| QT_QMAKE_DIR |                                | string | can be used to make use of custom versions of Qt             |

Please make these environment variables persistent if you override them. On macOS and Linux, you can do this by either editing your `$HOME/.bash_profile` or `$HOME/.profile`. On Windows you can simply use the advanced system settings.

After finished setting environment variables, you can begin installation process on your [[Linux|Installation on Linux]], [[Windows|Installation on Windows]] or [[macOS|Installation on macOS]] system.