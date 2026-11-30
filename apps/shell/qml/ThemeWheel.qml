import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

Item {
    id: root

    anchors.fill: parent

    property real cardWidth: cardHeight * 2
    property real cardHeight: height * 0.65
    property int currentIndex: 0
    property real focusedScale: 1.0
    property real unfocusedScale: 0.8
    property real focusedGap: cardWidth * 0.1
    property real unfocusedGap: cardWidth * 0.05
    property bool overlayMode: false

    focus: true

    Keys.onPressed: event => {
        if (event.key === Qt.Key_Right) {
            nextTheme();
            event.accepted = true;
        } else if (event.key === Qt.Key_Left) {
            previousTheme();
            event.accepted = true;
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            applyTheme();
            event.accepted = true;
        }
    }

    function nextTheme() {
        if (currentIndex < themes.length - 1)
            currentIndex++;
        var theme = themes[currentIndex];
        Config.accentColor = theme.accent;
        Config.highlightColor = theme.highlight;
        Config.windowColor = theme.window;
        Config.secondaryWindowColor = theme.section;
        Config.textColor = theme.text;
        Config.buttonColor = theme.button;
    }
    function previousTheme() {
        if (currentIndex > 0)
            currentIndex--;
        var theme = themes[currentIndex];
        Config.accentColor = theme.accent;
        Config.highlightColor = theme.highlight;
        Config.windowColor = theme.window;
        Config.secondaryWindowColor = theme.section;
        Config.textColor = theme.text;
        Config.buttonColor = theme.button;
    }
    function cardWidthAt(index) {
        return cardWidth * (index === currentIndex ? focusedScale : unfocusedScale);
    }
    function gap(leftIndex, rightIndex) {
        return (leftIndex === currentIndex || rightIndex === currentIndex) ? focusedGap : unfocusedGap;
    }
    function cardX(index) {
        var x = 0;

        for (var i = 0; i < index; i++) {
            x += cardWidthAt(i);
            x += gap(i, i + 1);
        }

        return x;
    }
    function totalWidth() {
        var total = 0;

        for (var i = 0; i < themes.length; i++) {
            total += cardWidthAt(i);

            if (i < wallpapers.length - 1)
                total += gap(i, i + 1);
        }
        return total;
    }
    function centeredCard(index) {
        return width / 2 + cardX(index) - cardX(currentIndex) - cardWidthAt(currentIndex) / 2;
    }
    function takeFocus() {
        root.forceActiveFocus();
    }
    function applyTheme() {
        var theme = themes[currentIndex];
        Config.stored.accentColor = theme.accent;
        Config.stored.highlightColor = theme.highlight;
        Config.stored.windowColor = theme.window;
        Config.stored.secondaryWindowColor = theme.section;
        Config.stored.textColor = theme.text;
        Config.stored.buttonColor = theme.button;
    }

    property var themes: [
        {
            name: "CHARON Default",
            accent: "#FFB49F",
            highlight: "#EF829A",
            window: "#1B1124",
            section: "#35213F",
            text: "#E7C8E1",
            button: "#E99AAF"
        },
        {
            name: "Lavender",
            accent: "#B99AEF",
            highlight: "#E6A6D8",
            window: "#191426",
            section: "#302640",
            text: "#F1E8FA",
            button: "#C9A6F2"
        },
        {
            name: "Ocean",
            accent: "#7CCFE0",
            highlight: "#8FE0C5",
            window: "#101C2A",
            section: "#203446",
            text: "#E5F4FA",
            button: "#75B9D1"
        }
    ]

    Item {
        id: themeRow

        width: parent.width
        height: parent.height * 0.75
        anchors.top: parent.top

        Repeater {
            model: root.themes

            delegate: Item {
                id: themeCard

                property var themeData: modelData
                property real previewScale: index === root.currentIndex ? root.focusedScale : root.unfocusedScale

                Behavior on previewScale {
                    NumberAnimation {
                        duration: 350
                        easing.type: Easing.OutCubic
                    }
                }

                width: root.cardWidthAt(index)
                height: parent.height
                anchors.verticalCenter: parent.verticalCenter

                x: root.centeredCard(index)

                Behavior on x {
                    NumberAnimation {
                        duration: 350
                        easing.type: Easing.OutCubic
                    }
                }

                Rectangle {
                    width: parent.width
                    height: root.cardHeight * (index === root.currentIndex ? root.focusedScale : root.unfocusedScale)
                    anchors.verticalCenter: parent.verticalCenter

                    radius: 16
                    color: Qt.darker(themeCard.themeData.window, 1.15)
                    border.width: index === root.currentIndex ? 2 : 1
                    border.color: index === root.currentIndex ? themeCard.themeData.highlight : Qt.lighter(themeCard.themeData.section, 1.2)

                    Behavior on width {
                        NumberAnimation {
                            duration: 350
                            easing.type: Easing.OutCubic
                        }
                    }

                    Behavior on height {
                        NumberAnimation {
                            duration: 350
                            easing.type: Easing.OutCubic
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.currentIndex = index;
                            root.forceActiveFocus();
                            var theme = themes[currentIndex];
                            Config.accentColor = theme.accent;
                            Config.highlightColor = theme.highlight;
                            Config.windowColor = theme.window;
                            Config.secondaryWindowColor = theme.section;
                            Config.textColor = theme.text;
                            Config.buttonColor = theme.button;
                        }
                    }

                    Column {
                        anchors.fill: parent
                        anchors.margins: 10 * themeCard.previewScale
                        spacing: 3 * themeCard.previewScale

                        Text {
                            text: themeCard.themeData.name
                            color: themeCard.themeData.text
                            font.pixelSize: 13 * themeCard.previewScale
                            font.bold: true
                            height: 18 * themeCard.previewScale
                        }

                        Row {
                            spacing: 16 * themeCard.previewScale

                            Column {
                                spacing: 3 * themeCard.previewScale

                                Repeater {
                                    model: [
                                        {
                                            name: "Accent",
                                            color: themeCard.themeData.accent
                                        },
                                        {
                                            name: "Highlight",
                                            color: themeCard.themeData.highlight
                                        },
                                        {
                                            name: "Window",
                                            color: themeCard.themeData.window
                                        }
                                    ]

                                    delegate: Row {
                                        height: 13 * themeCard.previewScale
                                        spacing: 7 * themeCard.previewScale

                                        Rectangle {
                                            width: 13 * themeCard.previewScale
                                            height: 13 * themeCard.previewScale
                                            radius: 3 * themeCard.previewScale
                                            color: modelData.color
                                            border.width: themeCard.previewScale
                                            border.color: "#55ffffff"
                                        }

                                        Text {
                                            text: modelData.name
                                            color: themeCard.themeData.text
                                            font.pixelSize: 11 * themeCard.previewScale
                                            verticalAlignment: Text.AlignVCenter
                                        }
                                    }
                                }
                            }

                            Column {
                                spacing: 3 * themeCard.previewScale

                                Repeater {
                                    model: [
                                        {
                                            name: "Section",
                                            color: themeCard.themeData.section
                                        },
                                        {
                                            name: "Button",
                                            color: themeCard.themeData.button
                                        },
                                        {
                                            name: "Text",
                                            color: themeCard.themeData.text
                                        }
                                    ]

                                    delegate: Row {
                                        height: 13 * themeCard.previewScale
                                        spacing: 7 * themeCard.previewScale

                                        Rectangle {
                                            width: 13 * themeCard.previewScale
                                            height: 13 * themeCard.previewScale
                                            radius: 3 * themeCard.previewScale
                                            color: modelData.color
                                            border.width: themeCard.previewScale
                                            border.color: "#55ffffff"
                                        }

                                        Text {
                                            text: modelData.name
                                            color: themeCard.themeData.text
                                            font.pixelSize: 11 * themeCard.previewScale
                                            verticalAlignment: Text.AlignVCenter
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Button {
        width: root.width * 0.2
        height: root.height * 0.2

        text: "Apply"

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: root.height * 0.05

        background: Rectangle {
            anchors.fill: parent
            radius: height / 2

            color: parent.down ? Qt.darker(Config.buttonColor, 1.2) : parent.hovered ? Qt.lighter(Config.buttonColor, 1.2) : Config.buttonColor
        }

        contentItem: Text {
            text: "Apply"
            color: Config.secondaryWindowColor
            font.pixelSize: 12
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        onClicked: {
            applyTheme();
        }
    }
}
