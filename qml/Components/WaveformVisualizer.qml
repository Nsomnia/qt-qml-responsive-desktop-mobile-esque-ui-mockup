import QtQuick
import Theme 1.0

Canvas {
    id: canvas

    property bool isPlaying: false
    property color barColor: Theme.mauve
    property color secondaryColor: Theme.pink
    property int barCount: 40
    property real animPhase: 0

    onIsPlayingChanged: {
        if (isPlaying) animTimer.start()
        else animTimer.stop()
    }

    Timer {
        id: animTimer
        interval: 33 // ~30fps visualizer
        repeat: true
        running: canvas.isPlaying
        onTriggered: {
            canvas.animPhase += 0.12
            canvas.requestPaint()
        }
    }

    onPaint: {
        var ctx = canvas.getContext("2d")
        ctx.clearRect(0, 0, canvas.width, canvas.height)

        var width = canvas.width
        var height = canvas.height
        var step = width / barCount
        var barWidth = Math.max(2, step - 3)

        for (var i = 0; i < barCount; i++) {
            var normI = i / barCount
            var sinVal = Math.sin(normI * Math.PI * 3 + animPhase)
            var cosVal = Math.cos(normI * Math.PI * 2 - animPhase * 1.3)
            
            var amplitude = canvas.isPlaying ? Math.abs(sinVal * 0.6 + cosVal * 0.4) : (0.15 + Math.sin(i * 0.5) * 0.1)
            var barHeight = Math.max(4, height * amplitude)

            var x = i * step + (step - barWidth) / 2
            var y = (height - barHeight) / 2

            // Gradient for visualizer bar
            var gradient = ctx.createLinearGradient(x, y, x, y + barHeight)
            gradient.addColorStop(0, barColor)
            gradient.addColorStop(1, secondaryColor)

            ctx.fillStyle = gradient
            ctx.beginPath()
            ctx.roundRect(x, y, barWidth, barHeight, 2)
            ctx.fill()
        }
    }

    Component.onCompleted: canvas.requestPaint()
    onWidthChanged: canvas.requestPaint()
    onHeightChanged: canvas.requestPaint()
}
