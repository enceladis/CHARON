import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import org.charon.shell

Item {
    id: root

    height: Config.dockHeight
    width: Config.dockWidth

    property int appSize: Config.dockHeight - (Config.dockHeight / 5)
    property bool spotlightOpen: false
    required property Item backgroundSource
    required property point backgroundOrigin

    Rectangle {
        id: dock
        height: Config.dockHeight
        width: Config.dockWidth
        radius: Config.dockCorners

        color: "transparent"

        ShaderEffectSource {
            id: dockBgCrop
            sourceItem: root.backgroundSource
            sourceRect: Qt.rect(root.backgroundOrigin.x, root.backgroundOrigin.y, root.width, root.height)
        }

        Item {
            id: dockMask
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
            source: dockBgCrop
            autoPaddingEnabled: false
            blurEnabled: Config.dockBlur
            blur: 0.55
            blurMax: 64
            maskEnabled: true
            maskSource: dockMask
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }

        Rectangle {
            id: glassOverlay
            anchors.fill: parent
            radius: dock.radius

            color: "#18ffffff"

            border.width: 1
            border.color: "#38ffffff"

            visible: Config.dockBlur
        }

        Rectangle {
            anchors.fill: parent
            radius: dock.radius
            color: "transparent"
            visible: Config.dockBlur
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
            radius: dock.radius
            visible: !Config.dockBlur
            color: Config.secondaryWindowColor
            border.width: 1
            border.color: Qt.lighter(Config.secondaryWindowColor, 1.1)
        }

        Button {
            id: spotlightOpener

            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            height: Config.dockHeight
            width: Config.dockHeight

            background: Rectangle {
                anchors.fill: parent
                color: parent.hovered ? "#26ffffff" : "transparent"
                radius: Config.dockCorners
            }

            contentItem: Image {
                id: spotlightIcon

                source: {
                    root.spotlightOpen === false ? "qrc:/qt/qml/org/charon/shell/assets/icons/normal-guinea.png" : "qrc:/qt/qml/org/charon/shell/assets/icons/shocked-guinea.png";
                }
                mipmap: true
                smooth: true

                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
            }

            onClicked: {
                root.spotlightOpen = !root.spotlightOpen;
            }
        }
    }
}
