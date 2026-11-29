import QtQuick
import Quickshell

Item {
    id: root

    property bool animateToCenter: false
    property bool returnToLeft: false
    property bool centered: false

    onReturnToLeftChanged: {
        if (returnToLeft)
            centered = false
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Timer {
        interval: Style.lockEnterDelay
        running: root.animateToCenter
        repeat: false

        onTriggered: {
            if (!root.returnToLeft)
                root.centered = true
        }
    }

    Column {
        x: root.centered
            ? (parent.width - width) / 2
            : Style.clockLeftMargin

        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: Style.clockVerticalOffset
        spacing: Style.clockSpacing

        Behavior on x {
            enabled: root.animateToCenter

            NumberAnimation {
                duration: Style.lockAnimationDuration
                easing.type: Easing.InOutCubic
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDateTime(clock.date, "hh:mm")
            color: Style.textColor
            font.family: Style.fontFamily
            font.pixelSize: Style.clockFontSize
            font.bold: true
        }

        Text {
            anchors.left: parent.left
            text: Qt.formatDateTime(
                clock.date, " ddd, MMM d"
            )
            color: Style.textColor
            font.family: Style.fontFamily
            font.pixelSize: Style.clockDateFontSize
            font.bold: true
        }
    }
}
