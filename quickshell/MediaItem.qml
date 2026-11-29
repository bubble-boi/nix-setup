import QtQuick

BarItem {
    id: root
    property bool playing: false
    property string track: ""
    property real maxWidth: 0
    readonly property real contentWidth: playing
        ? playingIcon.implicitWidth + Style.mediaIconGap + viewport.implicitWidth
        : viewport.implicitWidth

    visible: width >= Style.mediaMinWidth
    width: Math.min(maxWidth, Math.ceil(contentWidth) + 2 * Style.mediaPadding)
    source: Style.panelBackground

    Text {
        id: playingIcon
        visible: root.playing
        x: Style.mediaPadding
        anchors.verticalCenter: parent.verticalCenter
        text: "󰝚"
        font.family: Style.iconFontFamily
        font.pixelSize: Style.iconFontSize
        color: Style.darkTextColor
    }

    MarqueeText {
        id: viewport
        anchors.left: parent.left
        anchors.leftMargin: root.playing
            ? playingIcon.x + playingIcon.width + Style.mediaIconGap
            : Style.mediaPadding
        anchors.right: parent.right
        anchors.rightMargin: Style.mediaPadding
        anchors.verticalCenter: parent.verticalCenter
        height: parent.height
        text: root.track
        scrollEnabled: root.playing
    }
}
