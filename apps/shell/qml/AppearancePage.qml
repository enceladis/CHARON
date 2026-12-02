import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.charon.shell

Item {
    id: root
    Layout.fillWidth: true
    Layout.fillHeight: true

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        //header
        Rectangle {
            id: header
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: Config.secondaryWindowColor

            Text {
                text: "♡ Appearance ♡"
                color: Qt.lighter(Config.accentColor, 1.1)
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: 15
                font.pixelSize: 18
                font.bold: true
            }

            Button {
                id: revertAllDockChanges
                anchors.right: parent.right
                anchors.rightMargin: 30
                anchors.verticalCenter: parent.verticalCenter
                height: 25
                width: 175

                background: Rectangle {
                    anchors.fill: parent
                    color: parent.down ? Qt.darker(header.color, 1.2) : parent.hovered ? Qt.lighter(header.color, 1.2) : header.color
                    radius: parent.height / 2
                }

                contentItem: Text {
                    text: "Restore To Defaults ↺"
                    color: Config.textColor
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 50
                    font.pixelSize: 12
                }

                onClicked: {
                    Config.restoreDock();
                    Config.revertChanges();
                }
            }
        }

        ScrollView {
            id: generalPage
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.topMargin: 10
            Layout.bottomMargin: 10
            Layout.leftMargin: 10
            Layout.rightMargin: 10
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
                    color: Qt.lighter(Config.secondaryWindowColor, 1.1)
                    Layout.fillWidth: true
                    height: 200
                    radius: 15
                    ThemeWheel {}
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

        Rectangle {
            id: footer
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: Config.secondaryWindowColor

            Button {
                id: revertLiveDockChanges
                anchors.right: parent.right
                anchors.rightMargin: 130
                anchors.verticalCenter: parent.verticalCenter
                height: 30
                width: 80

                background: Rectangle {
                    anchors.fill: parent
                    border.width: 2
                    radius: Config.cornerRadius / 4
                    border.color: Config.textColor
                    color: parent.down ? Qt.darker(footer.color, 1.2) : parent.hovered ? Qt.lighter(footer.color, 1.2) : footer.color
                }

                contentItem: Text {
                    text: "Reset ↺"
                    color: Config.textColor
                    anchors.centerIn: parent
                    font.pixelSize: 12
                }

                onClicked: Config.revertChanges()
            }

            Button {
                id: applyDockChanges
                anchors.right: parent.right
                anchors.rightMargin: 30
                anchors.verticalCenter: parent.verticalCenter
                height: 30
                width: 80

                background: Rectangle {
                    anchors.fill: parent
                    radius: Config.cornerRadius / 4
                    color: parent.down ? Qt.darker(Config.highlightColor, 1.2) : parent.hovered ? Qt.lighter(Config.highlightColor, 1.2) : Config.highlightColor
                }

                contentItem: Text {
                    text: "Apply"
                    color: footer.color
                    anchors.centerIn: parent
                    font.pixelSize: 12
                }

                onClicked: Config.applyAppearance()
            }
        }
    }
}
