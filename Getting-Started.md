**Please make sure that you have successfully installed the binding first.**

You can find the instructions to install the binding \[[here|Installation]].

Most new examples can be found [here](https://github.com/therecipe/examples).

### Basic Examples

The basic examples are the ones you want to look into if you are just getting started. They show you the bare minimum of code and file structure needed to get the different technologies of Qt working.

To test them run something like:

-	`qtdeploy test desktop github.com/therecipe/examples/basic/widgets` [docs for Widgets](https://doc.qt.io/qt-5/qtwidgets-index.html)
-	`qtdeploy test desktop github.com/therecipe/examples/basic/quick` [docs for QML/Quick](https://doc.qt.io/qt-5/qtquick-index.html)
-	`qtdeploy test desktop github.com/therecipe/examples/basic/qml` [docs for QML](https://doc.qt.io/qt-5/qtqml-index.html)

### Advanced Examples

The advanced examples show you some more complex topics of Qt. Such as the usage of \[[qtrcc|https://github.com/therecipe/qt/wiki/Available-Tools#qtrcc]] and \[[qtmoc|https://github.com/therecipe/qt/wiki/Available-Tools#qtmoc]], how to create and use List, Table and TreeModels. How to properly use goroutines, the different ways to communicate with QML and also how to create your own QML instantiable Go types.

To test them run something like:

-	`qtdeploy test desktop github.com/therecipe/examples/advanced/widgets/tableview`
-	`qtdeploy test desktop github.com/therecipe/examples/advanced/qml_quick/tableview`

### Test Examples

The test examples show you how to write tests for widget and QML applications.

To test them run something like:

-	`go get -d -v github.com/therecipe/examples/...`
-	`cd $(go env GOPATH)/src/github.com/therecipe/examples`
-	`qtmoc desktop ./test/widgets`
-	`go test -v ./test/widgets`
-	`qtmoc desktop ./test/qml_quick`
-	`qtrcc desktop ./test/qml_quick`
-	`go test -v ./test/qml_quick`

### Deploy Examples

The deploy examples show you how to brand your application for the different targets with a custom icon and name.

To test them run something like:

-	`qtdeploy -docker build windows github.com/therecipe/examples/deploy/windows`
-	`qtdeploy build darwin github.com/therecipe/examples/deploy/darwin`
-	`qtdeploy -docker build linux github.com/therecipe/examples/deploy/linux`
-	`qtdeploy -docker build android github.com/therecipe/examples/deploy/android`

(You may need to install docker and pull the right docker images first)

### Misc Examples

The misc examples are a collection of various different examples, that got collected throughout the years. Some of them are ports of official Qt examples, others were created during development of the binding to test new technologies and some of them got submitted by contributors. The code quality varies strongly, and most of them will have to be rewritten at some point. You can find the full list [here](https://github.com/therecipe/qt/blob/master/internal/examples).

To test them run something like:

-	`qtdeploy test desktop github.com/therecipe/qt/internal/examples/widgets/line_edits`
-	`qtdeploy test desktop github.com/therecipe/qt/internal/examples/qml/gallery`
-	`qtdeploy test desktop github.com/therecipe/qt/internal/examples/quick/photoviewer`

### 3rd Party Examples/Demos/Applications

This is a list of 3rd Party applications that make use of this binding. Some of the are more complex than others, some of them might be (partially)broken and some of them are still in active development.

*Feel free to add your own repo (in alphabetical order)*

-	[akiyosi/gonvim](https://github.com/akiyosi/gonvim)
-	[5k3105/AM](https://github.com/5k3105/AM)
-	[5k3105/Coral](https://github.com/5k3105/Coral)
-	[5k3105/GolangHighlighter](https://github.com/5k3105/GolangHighlighter)
-	[5k3105/package_view](https://github.com/5k3105/package_view)
-	[5k3105/Pipeline-Editor](https://github.com/5k3105/Pipeline-Editor)
-	[5k3105/Sprite-Editor](https://github.com/5k3105/Sprite-Editor)
-	[5k3105/Trans-View](https://github.com/5k3105/Trans-View)
-	[5k3105/Tree-Edit-Example](https://github.com/5k3105/Tree-Edit-Example)
-	[Pragma-innovation/bgpflowspectool](https://github.com/Pragma-innovation/bgpflowspectool)
-	[aebruno/asteroid-top](https://github.com/aebruno/asteroid-top)
-	[aebruno/whisperfish](https://github.com/aebruno/whisperfish)
-	[amlwwalker/got-qt](https://github.com/amlwwalker/got-qt)
-	[amlwwalker/wingit](https://github.com/amlwwalker/wingit)
-	[apocelipes/schannel-qt5](https://github.com/apocelipes/schannel-qt5)
-	[chuckwagoncomputing/billing](https://github.com/chuckwagoncomputing/billing)
-	[chuckwagoncomputing/jobs](https://github.com/chuckwagoncomputing/jobs)
-	[dzhou121/crane](https://github.com/dzhou121/crane)
-	[dzhou121/gonvim](https://github.com/dzhou121/gonvim)
-	[esrrhs/fuckbaiduyun](https://github.com/esrrhs/fuckbaiduyun)
-	[esrrhs/pingtunnel-qt](https://github.com/esrrhs/pingtunnel-qt)
-	[gen2brain/url2img](https://github.com/gen2brain/url2img)
-	[hoffx/EduRM](https://github.com/hoffx/EduRM)
-	[joeblew99/qt-archi](https://github.com/joeblew99/qt-archi)
-	[jordanorelli/grpc-ui](https://github.com/jordanorelli/grpc-ui)
-	[rashwell/neochessqt](https://github.com/rashwell/neochessqt)
-	[theMomax/hermes](https://github.com/theMomax/hermes)
-	[turtlecoin/turtle-wallet-go](https://github.com/turtlecoin/turtle-wallet-go)
-	[Benaan/flyrics](https://github.com/Benaan/flyrics)
-	[BrianAllred/roboclicker](https://github.com/BrianAllred/roboclicker)
-	[DaleFarnsworth/codeplug](https://github.com/DaleFarnsworth/codeplug)
-	[GeertJohan/tune](https://github.com/GeertJohan/tune)
-	[Gskartwii/roblox-dissector](https://github.com/Gskartwii/roblox-dissector)
-	[KellyLSB/shubby](https://github.com/KellyLSB/shubby)
-	[KitlerUA/Parser](https://github.com/KitlerUA/Parser)
-	[Nordgedanken/Morpheus](https://github.com/Nordgedanken/Morpheus)
-	[Requaos/nzbPlanetUi](https://github.com/Requaos/nzbPlanetUi)
-	[seeruk/barbara](https://github.com/seeruk/barbara)
-	[TachibanaTsubasa/zju-cs](https://github.com/TachibanaTsubasa/zju-cs)
-	[WolfgangMau/chamgo-qt](https://github.com/WolfgangMau/chamgo-qt)
-	[akinobufujii/go-gui](https://github.com/akinobufujii/go-gui)
-	[allie/tdm](https://github.com/allie/tdm)
-	[averrin/norp_toolkit](https://github.com/averrin/norp_toolkit)
-	[bohdanlisovskyi/SSU-Golang-252-Chat](https://github.com/bohdanlisovskyi/SSU-Golang-252-Chat)
-	[echoziyicui/GoProject](https://github.com/echoziyicui/GoProject)
-	[erfanio/1pass](https://github.com/erfanio/1pass)
-	[firerainos/firerain-installer](https://github.com/firerainos/firerain-installer)
-	[gabeart10/golang_qt](https://github.com/gabeart10/golang_qt)
-	[lazy007/quickswitch](https://github.com/lazy007/quickswitch)
-	[lebauce/vlaunch](https://github.com/lebauce/vlaunch)
-	[lomocoin/BlockChain-File-Parsing](https://github.com/lomocoin/BlockChain-File-Parsing)
-	[nylser/inforbi-invoice](https://github.com/nylser/inforbi-invoice)
-	[pioz/gorrent](https://github.com/pioz/gorrent)
-	[rucuriousyet/qmlreloader](https://github.com/rucuriousyet/qmlreloader)
-	[satooon/qt-sample](https://github.com/satooon/qt-sample)
-	[schollz/croc](https://github.com/schollz/croc)
-	[stephenlyu/tview](https://github.com/stephenlyu/tview)
-	[terut/nagame](https://github.com/terut/nagame)
-	[vldsoar/SMRCA](https://github.com/vldsoar/SMRCA)
-	[xd1337/gameoflife](https://github.com/xd1337/gameoflife)
-	[yizheneng/GolangSerialTools](https://github.com/yizheneng/GolangSerialTools)
-	[zuiwuchang/sexy-filter](https://github.com/zuiwuchang/sexy-filter)
-       [fizzywhizbang/persona](https://github.com/fizzywhizbang/persona)
