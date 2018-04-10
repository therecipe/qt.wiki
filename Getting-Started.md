In this page we will create a simple application using [widgets](#widgets) and [QML](#qml). The application only consists of  one line edit for accepting input from user, and one button to show a message box. Before we begin, we assume that you :

- have [installed](https://golang.org/doc/install) Go 1.8+;
- have [[installed|Installation]] this binding; and
- have programming experience, especially in Go language.

Widgets
---

Widgets are the basic building blocks for graphical user interface (GUI) applications built with Qt. Each GUI component (e.g. buttons, labels, text editors) is a widget that is placed somewhere within a user interface window, or is displayed as an independent window. Each type of widget is provided by a subclass of [`QWidget`](http://doc.qt.io/qt-5/qwidget.html), which is itself a subclass of [`QObject`](http://doc.qt.io/qt-5/qobject.html). Using those widgets, we will create a simple application like this :

![Hello world in widgets](https://gist.githubusercontent.com/RadhiFadlillah/0b945595925873b63ed28fd81d0a5c06/raw/ff9c5820dc3f38cd5750777dd6de0ec49af1d760/hello-world-widget.gif)

First of all, create a directory in `GOPATH` for your application, for example `$GOPATH/src/qtexample`. After that create `main.go` within the directory, then write following codes :

```go
package main

import (
	"github.com/therecipe/qt/widgets"
	"os"
)

func main() {
	// Create application
	app := widgets.NewQApplication(len(os.Args), os.Args)

	// Create main window
	window := widgets.NewQMainWindow(nil, 0)
	window.SetWindowTitle("Hello World Example")
	window.SetMinimumSize2(200, 200)

	// Create main layout
	layout := widgets.NewQVBoxLayout()

	// Create main widget and set the layout
	mainWidget := widgets.NewQWidget(nil, 0)
	mainWidget.SetLayout(layout)

	// Create a line edit and add it to the layout
	input := widgets.NewQLineEdit(nil)
	input.SetPlaceholderText("1. write something")
	layout.AddWidget(input, 0, 0)

	// Create a button and add it to the layout
	button := widgets.NewQPushButton2("2. click me", nil)
	layout.AddWidget(button, 0, 0)

	// Connect event for button
	button.ConnectClicked(func(checked bool) {
		widgets.QMessageBox_Information(nil, "OK", input.Text(),
		widgets.QMessageBox__Ok, widgets.QMessageBox__Ok)
	})

	// Set main widget as the central widget of the window
	window.SetCentralWidget(mainWidget)

	// Show the window
	window.Show()

	// Execute app
	app.Exec()
}
```

At this point your app is finished and ready to [run](#starting-application).

QML
---

QML is a declarative language that allows user interfaces to be described in terms of their visual components and how they interact and relate with one another. Using [`QtQuick`](http://doc.qt.io/qt-5/qtquick-index.html) module, designers and developers can easily build fluid animated user interfaces in [`QML`](http://doc.qt.io/qt-5/qmlreference.html), and have the option of connecting these user interfaces to any back-end libraries. Using QML, we will create a simple application like this :

![Hello world in QML](https://gist.githubusercontent.com/RadhiFadlillah/0b945595925873b63ed28fd81d0a5c06/raw/ff9c5820dc3f38cd5750777dd6de0ec49af1d760/hello-world-qml.gif)

Just like before, first create a directory in `GOPATH` for your application, for example `$GOPATH/src/qtexample`. After that create `main.go` within the directory, then write following codes :

```go
package main

import (
	"github.com/therecipe/qt/core"
	"github.com/therecipe/qt/gui"
	"github.com/therecipe/qt/qml"
	"github.com/therecipe/qt/quickcontrols2"
	"os"
)

func main() {
    // Enable high DPI scaling
    core.QCoreApplication_SetAttribute(core.Qt__AA_EnableHighDpiScaling, true)

	// Create application
	gui.NewQGuiApplication(len(os.Args), os.Args)

	// Use the material style for qml
	quickcontrols2.QQuickStyle_SetStyle("material")

	// Create a QML application engine
	engine := qml.NewQQmlApplicationEngine(nil)

	// Load the main qml file
	engine.Load(core.NewQUrl3("qrc:/qml/main.qml", 0))

	// Execute app
	gui.QGuiApplication_Exec()
}
```

Next create `qml/main.qml` within the directory then write following codes :

```qml
import QtQuick 2.7
import QtQuick.Controls 2.1

ApplicationWindow {
  id: window
  visible: true
  title: "Hello World Example"
  minimumWidth: 400
  minimumHeight: 400

  Column {
    anchors.centerIn: parent

    TextField {
      id: input
      anchors.horizontalCenter: parent.horizontalCenter
      placeholderText: "1. write something"
    }

    Button {
      anchors.horizontalCenter: parent.horizontalCenter
      text: "2. click me"
      onClicked: dialog.open()
    }
  }

  Dialog {
    contentWidth: window.width / 2
    contentHeight: window.height / 4
    id: dialog
    standardButtons: Dialog.Ok

    contentItem: Label {
      text: input.text
    }
  }
}
```

At this point, your directory should look like this :

```
$GOPATH/src/qtexample/
├── main.go
└── qml/
    └── main.qml
```

Now your app is finished and ready to [run](#starting-application).

Starting Application
---

To start the application, open terminal in the project directory, then run :

```
qtdeploy test desktop
```

or if you use [[minimal installation|Installation#minimal-installation]], run :

```
qtdeploy -docker test desktop
```

What Next
---

Now you can check other [examples](https://github.com/therecipe/qt/blob/master/internal/examples) or start building your own application. Once finished, you can set the [[branding|Setting the Application Icon]] for your app, [[bundling|Bundling Assets]] your assets, and then [[deploying|Deploying Application]] your app to multiple platforms of your choice.