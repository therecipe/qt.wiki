Check this list for a problem that you have encountered:
* [Why is the initial setup using `qtsetup` so slow ?](#why-is-the-initial-setup-using-qtsetup-so-slow-)
* [Why is the deploying process using `qtdeploy` so slow ?](#why-is-the-deploying-process-using-qtdeploy-so-slow-)
* [Why are my `uint64` values not correct when using them in QML ?](#why-are-my-uint64-values-not-correct-when-using-them-in-qml-)

### Why is the initial setup using `qtsetup` so slow ?

The setup spends most of its time generating binding code and installing all of Qt packages, which in turn will speed up the compilation of your applications later. If you want, you can run minimal setup by exporting enviromental variable `QT_STUB=true` before running the setup, which thereby make the setup faster.

### Why is the deploying process using `qtdeploy` so slow ?

`qtdeploy` is slow, because it is intended to be used for deploying, and therefore takes some extra actions that may not be needed during development. If you want, you can use the `-fast` flag to skip most of the actions taken otherwise, and so drastically reduce the time it takes to compile your application. Do note before using `-fast` flag, you have to already running normal `qtdeploy` at leat once before.

### Why are my `uint64` values not correct when using them in QML?

QML is not able to handle 64 bit integers at the time of this writing. Check out the qt docs:
* [QML Basic Data Types](http://doc.qt.io/qt-5/qtqml-typesystem-basictypes.html)
* [QML Integer data type](http://doc.qt.io/qt-5/qml-int.html)

In case you do not require to interact with your `uint64` value as an integer, there is a workaround. Simply format your value to a `string` and pass that to QML. See this [issue](https://github.com/therecipe/qt/issues/712#issuecomment-427558214) for further details on that.