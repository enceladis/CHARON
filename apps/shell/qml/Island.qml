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
    required property point backgroundOrigin

    Rectangle {
        id: island
        anchors.fill: parent
        radius: Config.islandCorners
        color: "transparent"

        ShaderEffectSource {
            id: islandBgCrop
            sourceItem: root.backgroundSource
            sourceRect: Qt.rect(root.backgroundOrigin.x, root.backgroundOrigin.y, root.width, root.height)
        }

        Item {
            id: islandMask
            anchors.fill: parent
            layer.enabled: true
            visible: false

            Rectangle {
                anchors.fill: parent
                radius: island.radius
                color: "black"
            }
        }

        MultiEffect {
            anchors.fill: parent
            source: islandBgCrop
            autoPaddingEnabled: false
            blurEnabled: Config.islandBlur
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
            radius: island.radius

            color: "#18ffffff"

            border.width: 1
            border.color: "#38ffffff"
        }

        Rectangle {
            anchors.fill: parent
            radius: island.radius
            color: "transparent"
            gradient: Gradient {
                GradientStop {
                    position: 0.0
                    color: "#22ffffff"
                }
                GradientStop {
                    position: 0.35
                    color: "#00ffffff"
                }
            }
        }

        Rectangle {
            id: blurCover
            anchors.fill: parent
            radius: island.radius
            visible: !Config.islandBlur
            color: Config.secondaryWindowColor
            border.width: 1
            border.color: Qt.lighter(Config.secondaryWindowColor, 1.1)
        }

        Text {
            id: clock
            anchors.centerIn: parent
            color: Config.highlightColor
            font.pixelSize: Config.islandHeight / 2
            font.bold: true

            function updateTime() {
                var now = new Date();
                clock.text = now.toLocaleTimeString(Qt.locale(), "hh:mm AP");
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
