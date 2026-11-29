import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Button {
    id: root

    Layout.fillWidth: true

    property string iconText: ""
    property string page: ""
    property bool selected: false

    signal pageSelected(string page)

    background: Rectangle {
        radius: 50

        color: root.down
            ? Qt.darker(Config.secondaryWindowColor, 1.3)
            : root.hovered
                ? Qt.lighter(Config.secondaryWindowColor, 1.1)
                : Qt.darker(Config.secondaryWindowColor, 1.1)

        SelectionIndicator {
            selected: root.selected
        }
    }

    contentItem: Row {
        spacing: 7
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 15

        Text {
            text: root.iconText
            color: Config.textColor
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: root.text
            color: Config.textColor
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    onClicked: pageSelected(page)
}