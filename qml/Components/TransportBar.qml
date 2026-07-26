import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0

Rectangle {
    id: root

    property string currentTitle: "Midnight Cyberpunk Synth"
    property string currentStyle: "Synthwave / Darksynth • Suno v3.5"
    property string currentDuration: "03:42"
    property string currentTimeText: "01:15"
    property real progress: 0.34
    property bool isPlaying: false

    signal playPauseClicked()
    signal nextClicked()
    signal prevClicked()
    signal openVisualizerClicked()
    signal openLyricsClicked()

    height: 72
    color: Theme.mantle
    border.color: Qt.rgba(Theme.overlay0.r, Theme.overlay0.g, Theme.overlay0.b, 0.15)
    border.width: 1

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.spaceM
        anchors.rightMargin: Theme.spaceM
        spacing: Theme.spaceM

        // Track Info Box
        RowLayout {
            Layout.preferredWidth: 240
            Layout.alignment: Qt.AlignVCenter
            spacing: Theme.spaceM

            Rectangle {
                width: 48
                height: 48
                radius: Theme.radiusS
                color: Theme.surface0
                border.color: Theme.surface2

                Text {
                    anchors.centerIn: parent
                    text: "🎵"
                    font.pixelSize: 22
                }
            }

            ColumnLayout {
                spacing: 2
                Layout.fillWidth: true

                Text {
                    text: root.currentTitle
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeBody
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                }

                Text {
                    text: root.currentStyle
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSizeCaption
                    font.family: Theme.fontFamily
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                }
            }
        }

        // Center Controls & Progress
        ColumnLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
            spacing: 2

            // Playback controls
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: Theme.spaceS

                IconButton {
                    iconText: "⏮"
                    iconSize: 14
                    onClicked: root.prevClicked()
                }

                Rectangle {
                    width: 36
                    height: 36
                    radius: 18
                    color: Theme.mauve

                    Text {
                        anchors.centerIn: parent
                        text: root.isPlaying ? "⏸" : "▶"
                        color: Theme.crust
                        font.pixelSize: 14
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.playPauseClicked()
                    }
                }

                IconButton {
                    iconText: "⏭"
                    iconSize: 14
                    onClicked: root.nextClicked()
                }
            }

            // Seek Bar & Time
            RowLayout {
                Layout.fillWidth: true
                spacing: Theme.spaceS

                Text {
                    text: root.currentTimeText
                    color: Theme.overlay1
                    font.pixelSize: Theme.fontSizeCaption
                    font.family: Theme.fontMono
                }

                Slider {
                    id: seekSlider
                    Layout.fillWidth: true
                    value: root.progress

                    background: Rectangle {
                        x: seekSlider.leftPadding
                        y: seekSlider.topPadding + seekSlider.availableHeight / 2 - height / 2
                        implicitWidth: 200
                        implicitHeight: 4
                        width: seekSlider.availableWidth
                        height: implicitHeight
                        radius: 2
                        color: Theme.surface1

                        Rectangle {
                            width: seekSlider.visualPosition * parent.width
                            height: parent.height
                            color: Theme.mauve
                            radius: 2
                        }
                    }

                    handle: Rectangle {
                        x: seekSlider.leftPadding + seekSlider.visualPosition * (seekSlider.availableWidth - width)
                        y: seekSlider.topPadding + seekSlider.availableHeight / 2 - height / 2
                        implicitWidth: 10
                        implicitHeight: 10
                        radius: 5
                        color: seekSlider.hovered ? Theme.pink : Theme.mauve
                    }
                }

                Text {
                    text: root.currentDuration
                    color: Theme.overlay1
                    font.pixelSize: Theme.fontSizeCaption
                    font.family: Theme.fontMono
                }
            }
        }

        // Right Utilities (Visualizer button, Lyrics button, Volume)
        RowLayout {
            Layout.alignment: Qt.AlignVCenter
            spacing: Theme.spaceS

            IconButton {
                iconText: "🎬"
                hoverColor: Theme.green
                onClicked: root.openVisualizerClicked()
                ToolTip.visible: ma.containsMouse
                ToolTip.text: "Launch projectM Video Renderer"
            }

            IconButton {
                iconText: "📝"
                hoverColor: Theme.teal
                onClicked: root.openLyricsClicked()
                ToolTip.visible: ma.containsMouse
                ToolTip.text: "Open LLM Lyrics Assistant"
            }

            Text {
                text: "🔊"
                color: Theme.subtext0
                font.pixelSize: 14
            }

            Slider {
                id: volSlider
                Layout.preferredWidth: 70
                value: 0.8

                background: Rectangle {
                    x: volSlider.leftPadding
                    y: volSlider.topPadding + volSlider.availableHeight / 2 - height / 2
                    implicitWidth: 70
                    implicitHeight: 4
                    width: volSlider.availableWidth
                    height: implicitHeight
                    radius: 2
                    color: Theme.surface1

                    Rectangle {
                        width: volSlider.visualPosition * parent.width
                        height: parent.height
                        color: Theme.subtext0
                        radius: 2
                    }
                }

                handle: Rectangle {
                    x: volSlider.leftPadding + volSlider.visualPosition * (volSlider.availableWidth - width)
                    y: volSlider.topPadding + volSlider.availableHeight / 2 - height / 2
                    implicitWidth: 8
                    implicitHeight: 8
                    radius: 4
                    color: Theme.text
                }
            }
        }
    }
}
