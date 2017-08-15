There are two ways to bundling your application's assets :

- Putting the assets inside deployment folder; or
- Embedding the assets into your executable.

Deployment Folder
---

To use the deployment folder, you have to create a new folder with specific name (which different for each platform) in your project's root directory :

| Deployment Target | Deployment Folder's Name          |
|:-----------------:|:---------------------------------:|
| Windows           | `windows`                         |
| macOS             | `darwin`                          |
| Linux             | `linux`                           |
| Android           | `android` or `android-emulator`   |
| iOS               | `ios` or `ios-simulator`          |
| SailfishOS        | `sailfish` or `sailfish-emulator` |
| Raspberry Pi      | `rpiX`                            |

Embedding into Executable
---

To embed your assets into the executable file, you can just put the assets in project's root directory, and `qtdeploy` will automatically embed it into your executable.