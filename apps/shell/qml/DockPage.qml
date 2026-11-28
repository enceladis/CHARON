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
            id: dockPage
            anchors.fill: parent
            anchors.margins: 6

            ScrollBar.vertical.policy: ScrollBar.AsNeeded

            ColumnLayout {
                width: dockPage.width
                spacing: 6

                Rectangle {
                    id: dockSizeTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Dock Size"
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
                        to: 400
                        value: Config.dockWidth

                        width: 150

                        anchors.right: parent.right
                        anchors.rightMargin: 150
                        anchors.verticalCenter: parent.verticalCenter

                        onMoved: {
                            Config.dockWidth = dockWidthSlider.value
                        }
                    }

                    Text {
                        text: Math.round(1 + ((dockWidthSlider.value - 200) / 200) * 99) + "%"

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
                            Config.dockHeight = dockHeightSlider.value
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
                    id: dockAppearanceTitleCard
                    height: 30
                    Layout.fillWidth: true
                    radius: Config.cornerRadius
                    color: Config.secondaryWindowColor

                    Text {
                        text: "Dock Appearance"
                        anchors.centerIn: parent
                        color: Config.highlightColor
                        font.pixelSize: 18
                    }
                }
            }
        }
    }
}