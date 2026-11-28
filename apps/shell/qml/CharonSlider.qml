import QtQuick
import QtQuick.Controls
import org.charon.shell

Slider {
    id: root
    
    implicitHeight: 36
    implicitWidth: 200

    padding: 0

    background: Rectangle {
        x: root.leftPadding
        y: root.topPadding + root.availableHeight / 2 - height / 2

        width: root.availableWidth
        height: 20

        radius: height / 2
        color: Qt.darker(Config.secondaryWindowColor, 1.2)

        border.width: 2
        border.color: Qt.darker(Config.secondaryWindowColor, 1.1)

        Rectangle {
            width: parent.width * root.visualPosition
            height: parent.height
            radius: parent.radius
            color: Config.highlightColor
        }
    }

    handle: Rectangle {
        width: 20
        height: 20

        x: root.leftPadding + root.visualPosition * (root.availableWidth - width)
        y: root.topPadding + root.availableHeight / 2 - height / 2
        radius: height / 2
        color: Config.textColor

        scale: root.pressed ? 1.15 : 1

        Behavior on scale {
            NumberAnimation {
                duration: 120
                easing.type: Easing.OutCubic
            }
        }
    }
}