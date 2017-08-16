Deployment is process to make a software system available for use to other parties. With this binding, you can easily deploy your app to your system's platform using `qtdeploy` by running :

```
qtdeploy build desktop
```

However, for cross compiling to other platform beside yours, there might be additional steps that you have to do. For more details on deploying method to each platform, check table below.

|                          | Linux | Windows | macOS |
|:------------------------:|:------------------:|:------------------:|:------------------:|
| Linux                    | [[✔|Deploying Linux to Linux]] | ✔ | ✔ |
| Windows 32-bit (dynamic) | ✔ | ✔ | ✔ |
| Windows 32-bit (static)  | ✔ | ✔ | ✔ |
| Windows 64-bit (dynamic) | ✔ | ✔ | ✔ |
| Windows 64-bit (static)  | ✔ | ✔ | ✔ |
| macOS                    |   |   | ✔ |
| Android                  | ✔ | ✔ | ✔ |
| iOS                      |   |   | ✔ |
| SailfishOS               | ✔ | ✔ | ✔ |
| Raspberry Pi             | ✔ | ✔ | ✔ |