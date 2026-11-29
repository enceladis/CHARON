import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import org.charon.shell

Item {
    id: root

    height: Config.islandHeight
    width: Config.islandWidth

    property bool blurEnabled: Config.dockBlur
    required property Item backgroundSource

    Rectangle {
        id: dock
        anchors.fill: parent
        radius: Config.cornerRadius
        color: "transparent"

        ShaderEffectSource {
            id: islandBgCrop
            sourceItem: root.backgroundSource
            sourceRect: Qt.rect(root.x, root.y, root.width, root.height)
        }

        Item {
            id: islandMask
            anchors.fill: parent
            layer.enabled: true
            visible: false

            Rectangle {
                anchors.fill: parent
                radius: dock.radius
                color: "black"
            }
        }

        MultiEffect {
            anchors.fill: parent
            source: islandBgCrop
            autoPaddingEnabled: false
            blurEnabled: Config.dockBlur
            blur: 1.0
            blurMax: 64
            maskEnabled: true
            maskSource: islandMask
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }

        Rectangle {
            id: glassOverlay
            anchors.fill: parent
            radius: Config.cornerRadius

            color: "#4514141e"

            border.width: 1
            border.color: "#38ffffff"
        }

        Rectangle {
            anchors.fill: parent
            radius: Config.cornerRadius
            color: "transparent"
            gradient: Gradient {
                GradientStop {position: 0.0; color: "#22ffffff"}
                GradientStop {position: 0.35; color: "#00ffffff"}
            }
        }

        Text {
            id: clock
            anchors.centerIn: parent
            color: Config.highlightColor
            font.pixelSize: 20
            font.bold: true

            function updateTime() {
                var now = new Date()
                clock.text = now.toLocaleTimeString(Qt.locale(), "hh:mm AP" )
            }
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clock.updateTime()
        }
    }
}