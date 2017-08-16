Deployment is process to make a software system available for use to other parties. With this binding, you can easily deploy your app to your system's platform using `qtdeploy` by running :

```
qtdeploy build desktop
```

However, for cross compiling to other platform beside yours, there might be additional steps that you have to do. For more details on deploying method to each platform, check table below.

|                          | Linux              | Windows            | macOS              |
|:------------------------:|:------------------:|:------------------:|:------------------:|
| Linux                    | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| Windows 32-bit (dynamic) | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| Windows 32-bit (static)  | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| Windows 64-bit (dynamic) | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| Windows 64-bit (static)  | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| macOS                    |                    |                    | :heavy_check_mark: |
| Android                  | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| iOS                      |                    |                    | :heavy_check_mark: |
| SailfishOS               | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| Raspberry Pi             | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |