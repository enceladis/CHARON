import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.charon.shell

Item {
    id: root
    Layout.fillWidth: true
    Layout.fillHeight: true

    Rectangle {
        anchors.fill: parent
        color: "transparent"

        ScrollView {
            id: generalPage
            anchors.fill: parent
            anchors.margins: 10

            ScrollBar.vertical.policy: ScrollBar.AsNeeded

            ColumnLayout {
                width: generalPage.width
                spacing: 6

                Rectangle {
                    id: wallpaperSelectionTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "♡ Wallpaper ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    color: Qt.lighter(Config.secondaryWindowColor, 1.1)
                    Layout.fillWidth: true
                    height: 200
                    radius: 15
                    WallpaperWheel {}
                }

                Rectangle {
                    id: themeSeclectionTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "♡ Theme ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    id: sizesSelectionTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "♡ Corners and sizes ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    height: 100
                }
            }
        }
    }
}
