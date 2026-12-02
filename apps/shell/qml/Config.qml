pragma Singleton

import QtQuick
import QtCore

QtObject {
    //defaults
    //colors
    property color defaultAccentColor: "#FFB49F"
    property color defaultHighlightColor: "#EF829A"

    // Background colors
    property color defaultWindowColor: "#1B1124"
    property color defaultSecondaryWindowColor: "#35213F"

    // Text colors
    property color defaultTextColor: "#e7c8e1"

    // Button colors
    property color defaultButtonColor: "#E99AAF"

    //animations
    property bool defaultAnimationsEnabled: true
    property int defaultAnimationSpeed: 1

    //wallpaper
    property string defaultWallpaperPath: "qrc:/qt/qml/org/charon/shell/assets/wallpapers/background.png"

    //dock / island
    property int defaultIslandHeight: 50
    property int defaultIslandWidth: 200
    property int defaultDockHeight: 50
    property int defaultDockWidth: 300
    property int defaultDockMargin: 15
    property int defaultIslandMargin: 20
    property bool defaultDockBlur: true
    property bool defaultSettingsBlur: false
    property int defaultDockCorners: 20
    property bool defaultDockEnabled: true
    property bool defaultIslandEnabled: true
    property int defaultIslandCorners: 20
    property bool defaultIslandBlur: true

    //corners n stuff
    property int defaultCornerRadius: 20

    //Live config
    property color accentColor: stored.accentColor
    property color highlightColor: stored.highlightColor

    //backgrounds
    property color windowColor: stored.windowColor
    property color secondaryWindowColor: stored.secondaryWindowColor

    // Text colors
    property color textColor: stored.textColor

    // Button colors
    property color buttonColor: stored.buttonColor

    //animations
    property int animationsEnabled: stored.animationsEnabled
    property int animationSpeed: stored.animationSpeed

    //wallpaper
    property string wallpaperPath: stored.wallpaperPath

    //Island / dock
    property int dockHeight: stored.dockHeight
    property int dockWidth: stored.dockWidth
    property int islandHeight: stored.islandHeight
    property int islandWidth: stored.islandWidth
    property int islandMargin: stored.islandMargin
    property int dockMargin: stored.dockMargin
    property bool dockBlur: stored.dockBlur
    property bool settingsBlur: stored.settingsBlur
    property int dockCorners: stored.dockCorners
    property bool dockEnabled: stored.dockEnabled
    property bool islandEnabled: stored.islandEnabled
    property int islandCorners: stored.islandCorners
    property bool islandBlur: stored.islandBlur

    //corners n stuff
    property int cornerRadius: stored.cornerRadius

    //persistant storage
    property var stored: Settings {
        id: stored

        category: "Appearance"
        property color accentColor: "#FFB49F"
        property color highlightColor: "#EF829A"

        //backgrounds
        property color windowColor: "#1B1124"
        property color secondaryWindowColor: "#35213F"

        // Text colors
        property color textColor: "#e7c8e1"

        // Button colors
        property color buttonColor: "#E99AAF"

        //animations
        property bool animationsEnabled: true
        property int animationSpeed: 1

        //wallpaper
        property string wallpaperPath: "qrc:/qt/qml/org/charon/shell/assets/wallpapers/background.png"

        //island / dock
        property int dockHeight: 50
        property int dockWidth: 300
        property int islandHeight: 50
        property int islandWidth: 200
        property int islandMargin: 15
        property int dockMargin: 15
        property bool dockBlur: true
        property bool settingsBlur: false
        property int dockCorners: 20
        property bool dockEnabled: true
        property int islandCorners: 20
        property bool islandBlur: true
        property bool islandEnabled: true
        //corners n stuff
        property int cornerRadius: 20
    }

    //Restoring defaults
    function restoreDefaults() {
        stored.wallpaperPath = defaultWallpaperPath;
        stored.accentColor = defaultAccentColor;
        stored.highlightColor = defaultHighlightColor;
        stored.windowColor = defaultWindowColor;
        stored.secondaryWindowColor = defaultSecondaryWindowColor;
        stored.buttonColor = defaultButtonColor;
        stored.textColor = defaultTextColor;
        stored.wallpaperPath = defaultWallpaperPath;
        stored.dockHeight = defaultDockHeight;
        stored.dockWidth = defaultDockWidth;
        stored.dockBlur = defaultDockBlur;
        stored.islandCorners = defaultIslandCorners;
        stored.islandBlur = defaultIslandBlur;
        stored.islandEnabled = defaultIslandEnabled;
    }

    function restoreColors() {
        stored.accentColor = defaultAccentColor;
        stored.highlightColor = defaultHighlightColor;
        stored.windowColor = defaultWindowColor;
        stored.secondaryWindowColor = defaultSecondaryWindowColor;
        stored.buttonColor = defaultButtonColor;
        stored.textColor = defaultTextColor;
    }

    function restoreAnimations() {
    }

    function applyWallpaper() {
        stored.wallpaperPath = wallpaperPath;
    }

    function revertChanges() {
        accentColor = stored.accentColor;
        highlightColor = stored.highlightColor;
        windowColor = stored.windowColor;
        secondaryWindowColor = stored.secondaryWindowColor;
        buttonColor = stored.buttonColor;
        textColor = stored.textColor;
        wallpaperPath = stored.wallpaperPath;
        dockHeight = stored.dockHeight;
        dockWidth = stored.dockWidth;
        dockBlur = stored.dockBlur;
        dockCorners = stored.dockCorners;
        settingsBlur = stored.settingsBlur;
        dockMargin = stored.dockMargin;
        dockEnabled = stored.dockEnabled;
        islandHeight = stored.islandHeight;
        islandWidth = stored.islandWidth;
        islandMargin = stored.islandMargin;
        islandCorners = stored.islandCorners;
        islandBlur = stored.islandBlur;
        islandEnabled = stored.islandEnabled;
    }

    function restoreDock() {
        stored.dockMargin = defaultDockMargin;
        stored.dockCorners = defaultDockCorners;
        stored.dockWidth = defaultDockWidth;
        stored.dockHeight = defaultDockHeight;
        stored.dockBlur = defaultDockBlur;
        stored.dockEnabled = defaultDockEnabled;
    }

    function applyDock() {
        stored.dockMargin = dockMargin;
        stored.dockCorners = dockCorners;
        stored.dockWidth = dockWidth;
        stored.dockHeight = dockHeight;
        stored.dockBlur = dockBlur;
        stored.dockEnabled = dockEnabled;
    }

    function restoreGeneral() {
    }

    function restoreAppearance() {
    }

    function restoreIsland() {
        stored.islandMargin = defaultIslandMargin;
        stored.islandCorners = defaultIslandCorners;
        stored.islandWidth = defaultIslandWidth;
        stored.islandHeight = defaultIslandHeight;
        stored.islandBlur = defaultIslandBlur;
        stored.islandEnabled = defaultIslandEnabled;
    }

    function applyGeneral() {
    }

    function applyAppearance() {
    }

    function applyIsland() {
        stored.islandMargin = islandMargin;
        stored.islandCorners = islandCorners;
        stored.islandWidth = islandWidth;
        stored.islandHeight = islandHeight;
        stored.islandBlur = islandBlur;
        stored.islandEnabled = islandEnabled;
    }
}
