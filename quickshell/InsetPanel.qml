import QtQuick

Canvas {
    id: background
    property url source: Style.terminalBackground

    onAvailableChanged: if (available) { loadImage(source); requestPaint() }
    onImageLoaded: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()

    onPaint: {
        const ctx = getContext("2d")
        const w = width, h = height
        if (w <= 0 || h <= 0) return
        ctx.reset()
        ctx.clearRect(0, 0, w, h)
        ctx.save()
        ctx.beginPath()
        ctx.rect(0, 0, w, h)
        ctx.clip()
        ctx.fillStyle = Style.panelFallbackColor
        ctx.fillRect(0, 0, w, h)
        if (isImageLoaded(background.source))
            ctx.drawImage(background.source, 0, 0)

        ctx.strokeStyle = Style.shadowColor
        ctx.lineJoin = "miter"
        for (let i = Style.shadowLayers; i >= 1; --i) {
            ctx.lineWidth = i * Style.shadowStrokeStep
            ctx.globalAlpha = i === 1 ? Style.shadowInnerOpacity : Style.shadowOuterOpacity
            ctx.stroke()
        }
        ctx.globalAlpha = 1

        const depth = Math.min(Style.shadowDepth, w / 2, h / 2)
        for (const edge of [
            [0, 0, 0, depth, 0, 0, w, depth],
            [0, h, 0, h - depth, 0, h - depth, w, depth],
            [0, 0, depth, 0, 0, 0, depth, h],
            [w, 0, w - depth, 0, w - depth, 0, depth, h]
        ]) {
            const shade = ctx.createLinearGradient(edge[0], edge[1], edge[2], edge[3])
            shade.addColorStop(0, Style.shadowEdgeColor)
            shade.addColorStop(1, Style.shadowClearColor)
            ctx.fillStyle = shade
            ctx.fillRect(edge[4], edge[5], edge[6], edge[7])
        }
        ctx.restore()
    }
}
