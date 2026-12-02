import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.charon.shell

Item {
    id: root
    Layout.fillHeight: true
    Layout.fillWidth: true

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
                text: "♡ Island Settings ♡"
                color: Qt.lighter(Config.accentColor, 1.1)
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: 15
                font.pixelSize: 18
                font.bold: true
            }

            Button {
                id: revertAllIslandChanges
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
                    anchors.centerIn: parent
                    font.pixelSize: 12
                }

                onClicked: {
                    Config.restoreIsland();
                    Config.revertChanges();
                }
            }
        }

        //scroll
        ScrollView {
            id: islandPage

            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.topMargin: 10
            Layout.bottomMargin: 10
            Layout.leftMargin: 10
            Layout.rightMargin: 10

            ScrollBar.vertical.policy: ScrollBar.AsNeeded

            ColumnLayout {
                width: islandPage.width
                spacing: 10

                Rectangle {
                    id: islandSizeTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "♡ Island Size ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    id: islandWidthCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Island Width"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Sets how long the island is."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: islandWidthSlider

                        from: 100
                        to: 1920
                        value: Config.islandWidth

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.islandWidth = islandWidthSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(1 + ((islandWidthSlider.value - 100) / (1920 - 100)) * 99) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: islandHeightCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Island Height"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Sets how tall the island is, also affects the app size."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: islandHeightSlider

                        from: 20
                        to: 80
                        value: Config.islandHeight

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.islandHeight = islandHeightSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(1 + ((islandHeightSlider.value - 20) / 60) * 99) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: islandCornerCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Island Corners"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Affects the roundness of the islands corners."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: islandCornerSlider

                        from: 0
                        to: 50
                        value: Config.islandCorners

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.islandCorners = islandCornerSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(islandCornerSlider.value * 2) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: islandMarginCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Island Margin"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Changes the distance between the island and the top of your screen."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: islandMarginSlider

                        from: 0
                        to: 50
                        value: Config.islandMargin

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.islandMargin = islandMarginSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(islandMarginSlider.value * 2) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: dockAppearanceTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "♡ Island Appearance ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    id: toggleIslandBlurCard
                    color: Config.secondaryWindowColor
                    Layout.fillWidth: true
                    height: 100
                    radius: 15

                    Text {
                        text: "Enable island blur"
                        color: Config.accentColor
                        anchors.top: parent.top
                        anchors.topMargin: 15
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Turns the island blur on or off."
                        color: Config.textColor
                        anchors.top: parent.top
                        anchors.topMargin: 50
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        font.pixelSize: 12
                    }

                    Text {
                        text: "OFF"
                        color: Config.highlightColor
                        anchors.right: parent.right
                        anchors.rightMargin: 200
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    CharonSwitch {
                        id: dockBlurToggle

                        anchors.right: parent.right
                        anchors.rightMargin: 125
                        anchors.verticalCenter: parent.verticalCenter

                        checked: Config.islandBlur

                        onCheckedChanged: {
                            Config.islandBlur = checked;
                        }
                    }

                    Text {
                        text: "ON"
                        color: Config.highlightColor
                        anchors.right: parent.right
                        anchors.rightMargin: 100
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                Rectangle {
                    id: toggleIslandCard
                    color: Config.secondaryWindowColor
                    Layout.fillWidth: true
                    height: 100
                    radius: 15

                    Text {
                        text: "Toggle Island"
                        color: Config.accentColor
                        anchors.top: parent.top
                        anchors.topMargin: 15
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Enables or disables the island compeletly."
                        color: Config.textColor
                        anchors.top: parent.top
                        anchors.topMargin: 50
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        font.pixelSize: 12
                    }

                    Text {
                        text: "OFF"
                        color: Config.highlightColor
                        anchors.right: parent.right
                        anchors.rightMargin: 200
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    CharonSwitch {
                        id: islandEnabledToggle

                        anchors.right: parent.right
                        anchors.rightMargin: 125
                        anchors.verticalCenter: parent.verticalCenter

                        checked: Config.islandEnabled

                        onCheckedChanged: {
                            Config.islandEnabled = checked;
                        }
                    }

                    Text {
                        text: "ON"
                        color: Config.highlightColor
                        anchors.right: parent.right
                        anchors.rightMargin: 100
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
            }
        }

        Rectangle {
            id: footer
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: Config.secondaryWindowColor

            Button {
                id: revertLiveIslandChanges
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
                id: applyIslandChanges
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

                onClicked: Config.applyIsland()
            }
        }
    }
}
