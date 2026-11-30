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
                text: "♡ Dock Settings ♡"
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
                    anchors.centerIn: parent
                    font.pixelSize: 12
                }

                onClicked: {
                    Config.restoreDock();
                    Config.revertChanges();
                }
            }
        }

        //scroll
        ScrollView {
            id: dockPage

            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.topMargin: 10
            Layout.bottomMargin: 10
            Layout.leftMargin: 10
            Layout.rightMargin: 10

            ScrollBar.vertical.policy: ScrollBar.AsNeeded

            ColumnLayout {
                width: dockPage.width
                spacing: 10

                Rectangle {
                    id: dockSizeTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "♡ Dock Size ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    id: dockWidthCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Dock Width"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Sets how long the dock is."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: dockWidthSlider

                        from: 200
                        to: 1920
                        value: Config.dockWidth

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.dockWidth = dockWidthSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(1 + ((dockWidthSlider.value - 200) / (1920 - 200)) * 99) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: dockHeightCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Dock Height"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Sets how tall the dock is, also affects the app size."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: dockHeightSlider

                        from: 40
                        to: 80
                        value: Config.dockHeight

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.dockHeight = dockHeightSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(1 + ((dockHeightSlider.value - 40) / 40) * 99) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: dockCornerCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Dock Corners"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Affects the roundness of the docks corners."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: dockCornerSlider

                        from: 0
                        to: 50
                        value: Config.dockCorners

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.dockCorners = dockCornerSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(dockCornerSlider.value * 2) + "%"

                        anchors.top: parent.top
                        anchors.topMargin: 20
                        anchors.right: parent.right
                        anchors.rightMargin: 215

                        color: Config.accentColor
                        font.pixelSize: 15
                    }
                }

                Rectangle {
                    id: dockMarginCard
                    height: 100
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Dock Margin"
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 12
                        color: Config.accentColor
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Changes the distance between the dock and the bottom of your screen."
                        anchors.left: parent.left
                        anchors.top: parent.top
                        anchors.leftMargin: 12
                        anchors.topMargin: 35
                        color: Config.textColor
                        font.pixelSize: 12
                    }

                    CharonSlider {
                        id: dockMarginSlider

                        from: 0
                        to: 50
                        value: Config.dockMargin

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.dockMargin = dockMarginSlider.value;
                        }
                    }

                    Text {
                        text: Math.round(dockMarginSlider.value * 2) + "%"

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
                        text: "♡ Dock Appearance ♡"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    id: toggleDockBlurCard
                    color: Config.secondaryWindowColor
                    Layout.fillWidth: true
                    height: 100
                    radius: 15

                    Text {
                        text: "Enable dock blur"
                        color: Config.accentColor
                        anchors.top: parent.top
                        anchors.topMargin: 15
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Turns the dock blur on or off."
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

                        checked: Config.dockBlur

                        onCheckedChanged: {
                            Config.dockBlur = checked;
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
                    id: toggleDockCard
                    color: Config.secondaryWindowColor
                    Layout.fillWidth: true
                    height: 100
                    radius: 15

                    Text {
                        text: "Toggle Dock"
                        color: Config.accentColor
                        anchors.top: parent.top
                        anchors.topMargin: 15
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                        font.pixelSize: 15
                    }

                    Text {
                        text: "Enables or disables the dock compeletly."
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
                        id: dockEnabledToggle

                        anchors.right: parent.right
                        anchors.rightMargin: 125
                        anchors.verticalCenter: parent.verticalCenter

                        checked: Config.dockEnabled

                        onCheckedChanged: {
                            Config.dockEnabled = checked;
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

                onClicked: Config.applyDock()
            }
        }
    }
}
