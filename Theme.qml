pragma Singleton
import QtQuick 2.15
import QtQuick.Controls 2.15


QtObject {
    property QtObject colors: QtObject { id: c; Component.onCompleted: console.log("colors ready") }
    property QtObject fonts: QtObject { id: f; Component.onCompleted: console.log("fonts ready") }

      Component.onCompleted: {
          var cComp = Qt.createComponent("qrc:/Colors.qml")
          colors = cComp.createObject(this)

          var fComp = Qt.createComponent("qrc:/Fonts.qml")
          fonts = fComp.createObject(this)
      }
    property url logo: "qrc:/icons/logo.png"
}
