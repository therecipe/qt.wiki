Deployment is process to make a software system available for use to other parties. With this binding, you can easily deploy your app to your system's platform using `qtdeploy` by running :

```
qtdeploy build desktop
```

However, for cross compiling to other platform beside yours, there might be additional steps that you have to do. For more details on deploying method to each platform, check table below.

| From → To ↓ | Linux | Windows | macOS |
|:-----------------------:|:-----:|:-------:|:-----:|
| Linux                   | [[✔\|Deploying Linux to Linux]] | [[✔\|Deploying Windows to Linux]] | [[✔\|Deploying macOS to Linux]] |
| Windows 32-bit (shared) | [[✔\|Deploying Linux to Windows 32 bit Shared]] | ✔ | [[✔\|Deploying macOS to Windows 32 bit]] |
| Windows 32-bit (static) | [[✔\|Deploying Linux to Windows 32 bit Static]] | ✔ | [[✔\|Deploying macOS to Windows 32 bit]] |
| Windows 64-bit (shared) | [[✔\|Deploying Linux to Windows 64 bit Shared]] | ✔ | [[✔\|Deploying macOS to Windows 64 bit]] |
| Windows 64-bit (static) | [[✔\|Deploying Linux to Windows 64 bit Static]] | ✔ | [[✔\|Deploying macOS to Windows 64 bit]] |
| macOS                   |   |   | [[✔\|Deploying macOS to macOS]] |
| Android                 | [[✔\|Deploying Linux to Android]] | [[✔\|Deploying Windows to Android]] | [[✔\|Deploying macOS to Android]] |
| iOS                     |   |   | [[✔\|Deploying macOS to iOS]] |
| SailfishOS              | ✔ | ✔ | ✔ |
| Raspberry Pi            | ✔ | ✔ | ✔ |