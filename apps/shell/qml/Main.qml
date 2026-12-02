import QtQuick
import QtQuick.Controls
import org.charon.shell
import QtQuick.Effects

ApplicationWindow {
    id: root

    visible: true
    width: 1920
    height: 1080

    Wallpaper {
        id: wallpaper
        anchors.fill: parent
    }

    title: "CHARON"

    color: "transparent"

    Button {
        text: "Open Settings"

        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        background: Rectangle {
            color: Config.buttonColor
            width: 100
            height: 20
            radius: 10
            anchors.fill: parent
        }
        contentItem: Text {
            text: parent.text
            color: Config.textColor
            font.pixelSize: 10
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter
        }
        onClicked: {
            settingsLoader.active = true;
        }
    }

    Loader {
        id: settingsLoader

        active: false
        source: "SettingsWindow.qml"

        onLoaded: {
            item.closeSettings.connect(() => {
                settingsLoader.active = false;
            });
        }
    }

    Loader {
        id: islandLoader

        active: Config.islandEnabled
        sourceComponent: Component {
            Island {
                backgroundSource: wallpaper
                backgroundOrigin: Qt.point(islandLoader.x, islandLoader.y)
            }
        }

        anchors {
            top: parent.top
            topMargin: Config.islandMargin
            horizontalCenter: parent.horizontalCenter
        }
    }

    Loader {
        id: dockLoader

        active: Config.dockEnabled
        sourceComponent: Component {
            Dock {
                backgroundSource: wallpaper
                backgroundOrigin: Qt.point(dockLoader.x, dockLoader.y)
            }
        }

        anchors {
            bottom: parent.bottom
            bottomMargin: Config.dockMargin
            horizontalCenter: parent.horizontalCenter
        }
    }

    Button {
        width: 100
        height: 50
        x: 500
        y: 500

        contentItem: Text {
            text: "restore Defaults"
            color: Config.textColor
        }

        background: Rectangle {
            color: Config.buttonColor
        }

        onClicked: Config.restoreColors()
    }
}
