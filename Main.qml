import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import AppTheme 1.0


ApplicationWindow {
    id: window
    visible: true
    width: 400
    height: 350
    title: "Styled Tabs Example"

   /* property QtObject theme: {
        var comp = Qt.createComponent("qrc:/Theme.qml")
        if (comp.status === Component.Ready) {
            console.log("##### INSTANTIATED AND WORKING ##############")
            return comp.createObject(window)
        } else {
            console.error("Failed to load Theme.qml:", comp.errorString())
            return null
        }
    }*/
    ColumnLayout {
        anchors.fill: parent
        spacing: 10

        // Logo

        // Custom tab buttons
        RowLayout {
            Layout.fillWidth: true
            spacing: 0

            Button {
                text: "Home"
                Layout.fillWidth: true
                background: Rectangle { color: Theme.colors.primary }
                onClicked: stack.currentIndex = 0
            }
            Button {
                text: "Settings"
                Layout.fillWidth: true
                background: Rectangle { color: Theme.colors.secondary }
                onClicked: stack.currentIndex = 1
            }
        }

        // Pages
        StackLayout {
            id: stack
            Layout.fillWidth: true
            Layout.fillHeight: true

            TabPage { labelText: "Welcome to Home"  }
            TabPage { labelText: "Settings Content Here" }
        }

        // Accent button
        Button {
            text: "Click Me"
            Layout.alignment: Qt.AlignHCenter
            background: Rectangle {
                color: Theme.colors.accent
                radius: 6
            }
        }
    }
}
