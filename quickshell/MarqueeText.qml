import QtQuick

Item {
    id: root

    property string text: ""
    property bool scrollEnabled: true
    property real offset: 0

    readonly property bool scrolling:
    scrollEnabled && width > 0 && implicitWidth > width

    implicitWidth: stationary.implicitWidth
    implicitHeight: stationary.implicitHeight

    clip: true

    onScrollingChanged: offset = 0

    onTextChanged: {
        offset = 0
        marquee.requestPaint()
    }

    onOffsetChanged: marquee.requestPaint()

    BarText {
        id: stationary

        text: root.text
        anchors.verticalCenter: parent.verticalCenter
        x: root.scrollEnabled ? 0 : (parent.width - width) / 2
        visible: !root.scrolling
    }

    Canvas {
        id: marquee

        anchors.fill: parent
        visible: root.scrolling

        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onVisibleChanged: requestPaint()

        onPaint: {
            const ctx = getContext("2d")

            ctx.reset()
            ctx.clearRect(0, 0, width, height)

            if (!root.scrolling || width <= 0)
                return

                ctx.font = "bold " + Style.barFontSize
                + "px '" + Style.fontFamily + "'"

                ctx.textBaseline = "middle"
                ctx.fillStyle = Style.darkTextColor

                const period = Math.max(
                    1,
                    ctx.measureText(root.text).width + Style.marqueeGap
                )

                const position = root.offset % period

                for (let x = -position; x < width; x += period)
                    ctx.fillText(root.text, x, height / 2)

                    const fade = Math.min(
                        Style.marqueeFadeWidth,
                        width / 2
                    )

                    const gradient = ctx.createLinearGradient(
                        0, 0, width, 0
                    )

                    gradient.addColorStop(0, Style.transparentColor)
                    gradient.addColorStop(fade / width, Style.maskOpaqueColor)
                    gradient.addColorStop(1 - fade / width, Style.maskOpaqueColor)
                    gradient.addColorStop(1, Style.transparentColor)

                    ctx.globalCompositeOperation = "destination-in"
                    ctx.fillStyle = gradient
                    ctx.fillRect(0, 0, width, height)
                    ctx.globalCompositeOperation = "source-over"
        }
    }

    Timer {
        interval: 16
        repeat: true
        running: root.scrolling && root.text.length > 0

        onTriggered: root.offset +=
        Style.marqueeSpeed * interval / 1000
    }
}
