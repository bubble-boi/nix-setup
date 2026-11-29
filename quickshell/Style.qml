pragma Singleton

import QtQuick
import Quickshell

Singleton {
    // Palette
    readonly property color textColor: "#d8d8d8"
    readonly property color darkTextColor: "#000000"
    readonly property color mutedTextColor: "#505050"
    readonly property color errorColor: "#d80000"
    readonly property color backgroundColor: "#000000"
    readonly property color panelFallbackColor: "#181818"
    readonly property color selectionColor: "#000000"
    readonly property color transparentColor: "transparent"
    readonly property color maskOpaqueColor: "#ffffff"

    // Typography
    readonly property string fontFamily: "BIZ UDP明朝"
    readonly property string monoFontFamily: "Courier Prime"
    readonly property string iconFontFamily: "ProFont Nerd Font"
    readonly property int barFontSize: 11
    readonly property int iconFontSize: 13
    readonly property int bodyFontSize: 13
    readonly property int inputFontSize: 15
    readonly property int lockFontSize: 14
    readonly property int lockIconSize: 48
    readonly property int clockFontSize: 80
    readonly property int clockDateFontSize: 20
    readonly property string notificationFontFamily: "Lugrasimo"
    readonly property int notificationTitleSize: 18
    readonly property int notificationBodySize: 14

    // Textures
    readonly property string imageDirectory: "file://" + Quickshell.env("HOME") + "/.local/share/img/"
    readonly property url panelBackground: imageDirectory + "item_bg.png"
    readonly property url terminalBackground: imageDirectory + "term_bg.png"
    readonly property url wallpaper: imageDirectory + "wallpaper.png"
    readonly property url notificationBackground: imageDirectory + "notify_bg.png"

    // Inset shadows
    readonly property color shadowColor: "#000000"
    readonly property color shadowClearColor: Qt.rgba(0, 0, 0, 0)
    readonly property color shadowEdgeColor: Qt.rgba(0, 0, 0, 0.35)
    readonly property int shadowLayers: 3
    readonly property real shadowStrokeStep: 2
    readonly property real shadowInnerOpacity: 0.10
    readonly property real shadowOuterOpacity: 0.055
    readonly property real shadowDepth: 4

    // Geometry
    readonly property int barHeight: 22
    readonly property int barChipGap: 3
    readonly property int barTextPadding: 40
    readonly property int barEdgeTextOffset: 7
    readonly property int workspaceWidth: 50
    readonly property int activeWorkspaceWidth: 80
    readonly property int workspaceRemovalDelay: 20
    readonly property int mediaMaxWidth: 300
    readonly property real mediaMaxWidthRatio: 0.42
    readonly property int mediaMinWidth: 60
    readonly property int mediaPadding: 24
    readonly property int mediaIconGap: 6
    readonly property int marqueeGap: 36
    readonly property int marqueeFadeWidth: 18
    readonly property real marqueeSpeed: 34.375
    readonly property int clockLeftMargin: 100
    readonly property int clockVerticalOffset: -300
    readonly property int clockSpacing: 10
    readonly property int lockIconBottomMargin: 100
    readonly property int lockInputMaxWidth: 640
    readonly property int lockInputHeight: 56
    readonly property int lockInputScreenMargin: 48
    readonly property int lockStatusGap: 6

    // Motion
    readonly property int panelAnimationDuration: 280
    readonly property int fastAnimationDuration: 180
    readonly property int lockAnimationDuration: 450
    readonly property int lockEnterDelay: 100
    readonly property int lockExitDelay: lockAnimationDuration + 50
}
