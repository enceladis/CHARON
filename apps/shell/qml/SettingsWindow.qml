import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root

    signal closeSettings

    width: 1000
    height: 700
    visible: true
    title: "charon settings"

    color: Config.windowColor

    property string currentPage: "General"

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Top bar
        Rectangle {
            id: topBar
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: Qt.lighter(Config.secondaryWindowColor, 1.2)

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

                text: "❤ Settings ❤"
                color: Config.highlightColor
                font.pixelSize: 25
                font.bold: true
            }

            Button {
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                anchors.rightMargin: 20

                background: Rectangle {
                    width: 20
                    height: 20
                    radius: 5
                    color: parent.down ? Config.secondaryWindowColor : parent.hovered ? Qt.lighter(Config.secondaryWindowColor, 1.4) : Qt.lighter(Config.secondaryWindowColor, 1.2)
                }

                contentItem: Text {
                    text: "×"
                    font.pixelSize: 12
                    color: Config.accentColor
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.leftMargin: 7
                    anchors.topMargin: 2
                }

                onClicked: {
                    Config.revertChanges();
                    root.closeSettings();
                    root.currentPage = "General";
                }
            }
        }

        // Main area
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // Sidebar
            Rectangle {
                Layout.preferredWidth: 180
                Layout.fillHeight: true
                color: Qt.darker(Config.secondaryWindowColor, 1.1)
                border.width: 1
                border.color: Qt.lighter(Config.secondaryWindowColor, 1.2)

                ScrollView {
                    id: sidebarScroll
                    anchors.fill: parent
                    anchors.margins: 4

                    ScrollBar.vertical.policy: ScrollBar.AsNeeded

                    ColumnLayout {
                        width: sidebarScroll.width - 8
                        spacing: 4

                        Repeater {
                            model: [
                                {
                                    name: "General",
                                    icon: "⚙",
                                    page: "General"
                                },
                                {
                                    name: "Appearance",
                                    icon: "♡",
                                    page: "Appearance"
                                },
                                {
                                    name: "Island",
                                    icon: "▤",
                                    page: "Island"
                                },
                                {
                                    name: "Dock",
                                    icon: "▣",
                                    page: "Dock"
                                },
                                {
                                    name: "Desktop",
                                    icon: "▧",
                                    page: "Desktop"
                                },
                                {
                                    name: "Notifications",
                                    icon: "♧",
                                    page: "Notifications"
                                },
                                {
                                    name: "About",
                                    icon: "ⓘ",
                                    page: "About"
                                }
                            ]

                            delegate: SettingsButton {
                                text: modelData.name
                                iconText: modelData.icon
                                page: modelData.page

                                selected: root.currentPage === modelData.page

                                onPageSelected: function (page) {
                                    root.currentPage = page;
                                }
                            }
                        }
                    }
                }
            }

            // Content area
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: Config.windowColor
                border.width: 1
                border.color: Qt.lighter(Config.windowColor, 1.25)

                StackLayout {
                    anchors.fill: parent

                    currentIndex: {
                        switch (root.currentPage) {
                        case "General":
                            return 0;
                        case "Appearance":
                            return 1;
                        case "Desktop":
                            return 2;
                        case "Notifications":
                            return 3;
                        case "About":
                            return 4;
                        case "Dock":
                            return 5;
                        case "Island":
                            return 6;
                        default:
                            return 0;
                        }
                    }
                    GeneralPage {}
                    AppearancePage {}
                    DesktopPage {}
                    NotificationsPage {}
                    AboutPage {}
                    DockPage {}
                    IslandPage {}
                }
            }
        }
    }
}
