import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import AppTheme 1.0

Page {
    id: page

    // Custom property
    property string labelText: ""

    Component.onCompleted: {
          console.log("##### TabPage created with labelText =", labelText)
      }

    ColumnLayout {
        anchors.fill: parent
        spacing: 10

        Label {
            id: label
            text: page.labelText    // bind to TabPage property
            color: Theme.colors.text
            font.pixelSize: Theme.fonts.bodySize
            font.family: Theme.fonts.family
            wrapMode: Text.Wrap
            Layout.fillWidth: true   // 🔑 ensures it expands
        }
    }
}
