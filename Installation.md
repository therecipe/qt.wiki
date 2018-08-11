**Please always make environmental variables persistent if you override them.**

You can do this by either editing your `$HOME/.bash_profile` or `$HOME/.profile` on macOS or Linux.

Don't forget to run `source $HOME/.bash_profile` or `source $HOME/.profile` afterwards.

On Windows you can simply use the advanced system settings.

Also don't forget to restart the command prompt to get the new environmental variables.

#### General environmental variables:

You usually won't need to override these, only if you install Qt in a custom location or want to test a different version of Qt.

| Variable   | Default                           | Type   | Note                                                                                                                          |
|:----------:|:---------------------------------:|:------:|:-----------------------------------------------------------------------------------------------------------------------------:|
|   QT_DIR   | $HOME/Qt(5.11.1) or C:\Qt(5.11.1) | string | should point to the root folder of your Qt installation; can also be temporary set for `qtdeploy` by using the `-qt_dir` flag |
| QT_VERSION |              5.11.1               | string |                           can also be temporary set for `qtdeploy` by using the `-qt_version` flag                            |

#### Special purpose environmental variables:

You will only need to override these very rarely, so you can probably ignore them for now.

| Variable         | Default | Type   | Note                                                                                                                                                                           |
|:----------------:|:-------:|:------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------:|
|     QT_DEBUG     |  false  |  bool  | set this to `true` if you want to print the called Qt function names at runtime (warning: very verbose; you may need to re-run the setup with this beeing set to make it work) |
| QT_DEBUG_CONSOLE |  false  |  bool  |                                                       set this to `true` to enable the console output for Windows builds                                                       |
|     QT_STUB      |  false  |  bool  |                             can be set to `true` to make the binding installation possible on machines with less than 2gb ram or on 32-bit systems                             |
|   QT_QMAKE_DIR   |         | string |                                                                can be used to make use of custom versions of Qt                                                                |

#### Go >= 1.10 specific environmental variables:

If you use Go 1.10 or newer you will need to export these environmental variables, if you want to keep using `go build ...`

```bash
CGO_CXXFLAGS_ALLOW=".*" 
CGO_LDFLAGS_ALLOW=".*" 
CGO_CFLAGS_ALLOW=".*" 
```

`qtdeploy` defaults internally to `.*`, for the `CGO_*_ALLOW` flags if you didn't explicitly defined them yourself.

You can find additional infos about this issue here: [golang/go#23672](https://github.com/golang/go/issues/23672), [golang/go#23749](https://github.com/golang/go/issues/23749) and [golang/go#24703](https://github.com/golang/go/issues/24703).

*These environmental variables will hopefully only be needed temporarily and the need to manually whitelist all the flags might be gone with Go 1.11*

---

Now that you are done with the environmental variables you can start with the installation:

\[[Installation on Windows|Installation on Windows]]

\[[Installation on macOS|Installation on macOS]]

\[[Installation on Linux|Installation on Linux]]
