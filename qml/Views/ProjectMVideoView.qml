import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import Components 1.0

ScrollView {
    id: root
    contentWidth: availableWidth
    clip: true

    property bool isRendering: false
    property real renderProgress: 0.0
    property string activePreset: "Milkdrop 2 - Cyber Neon Tunnel"

    ColumnLayout {
        width: root.availableWidth
        spacing: Theme.spaceL

        // Header Title
        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                spacing: 2
                Text {
                    text: "projectM Visualizer & FFmpeg Video Synthesizer"
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeHeading2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                }
                Text {
                    text: "Synthesize reactive music videos from Suno audio using Milkdrop presets & hardware acceleration"
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSizeBodySmall
                }
            }

            Item { Layout.fillWidth: true }

            PrimaryButton {
                text: root.isRendering ? "Cancel Render" : "Render Video with FFmpeg"
                icon: "🎬"
                loading: root.isRendering
                onClicked: {
                    if (root.isRendering) {
                        root.isRendering = false
                        renderTimer.stop()
                        root.renderProgress = 0.0
                    } else {
                        root.isRendering = true
                        root.renderProgress = 0.0
                        renderTimer.start()
                    }
                }
            }

            Timer {
                id: renderTimer
                interval: 200
                repeat: true
                onTriggered: {
                    root.renderProgress += 0.04
                    if (root.renderProgress >= 1.0) {
                        root.renderProgress = 1.0
                        root.isRendering = false
                        renderTimer.stop()
                    }
                }
            }
        }

        // Render Progress Bar Card
        Card {
            visible: root.isRendering || root.renderProgress >= 1.0
            Layout.fillWidth: true
            Layout.preferredHeight: 70
            colorBg: Theme.mantle

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: Theme.spaceM
                spacing: 6

                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: root.renderProgress >= 1.0 ? "🎉 Video Synthesis Complete!" : "FFmpeg Encoding Video (h264_videotoolbox)..."
                        color: root.renderProgress >= 1.0 ? Theme.green : Theme.mauve
                        font.weight: Font.Bold
                    }
                    Item { Layout.fillWidth: true }
                    Text {
                        text: Math.round(root.renderProgress * 100) + "%"
                        color: Theme.text
                        font.family: Theme.fontMono
                        font.weight: Font.Bold
                    }
                }

                ProgressBar {
                    Layout.fillWidth: true
                    value: root.renderProgress
                }
            }
        }

        // Split Main Section: Preview Canvas + Preset / Config Panel
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spaceL

            // Video Preview Canvas Card
            Card {
                Layout.fillWidth: true
                Layout.preferredHeight: 440
                colorBg: Theme.crust

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceS

                    RowLayout {
                        Layout.fillWidth: true
                        Text {
                            text: "projectM OpenGL Preview Window"
                            color: Theme.subtext1
                            font.weight: Font.Bold
                            font.pixelSize: Theme.fontSizeBodySmall
                        }
                        Item { Layout.fillWidth: true }
                        Rectangle {
                            implicitWidth: 80
                            implicitHeight: 22
                            radius: 11
                            color: Theme.surface0
                            Text {
                                anchors.centerIn: parent
                                text: "60.0 FPS"
                                color: Theme.green
                                font.pixelSize: 11
                                font.family: Theme.fontMono
                            }
                        }
                    }

                    // Interactive projectM Canvas Simulation
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Theme.radiusM
                        color: "#0a0a12"
                        clip: true

                        WaveformVisualizer {
                            anchors.fill: parent
                            anchors.margins: 20
                            isPlaying: true
                            barCount: 60
                            barColor: Theme.mauve
                            secondaryColor: Theme.teal
                        }

                        // Watermark Overlay & Active Track Badge
                        Rectangle {
                            anchors.left: parent.left
                            anchors.bottom: parent.bottom
                            anchors.margins: 16
                            implicitWidth: trackText.implicitWidth + 24
                            implicitHeight: 32
                            radius: Theme.radiusS
                            color: Qt.rgba(Theme.mantle.r, Theme.mantle.g, Theme.mantle.b, 0.75)

                            Row {
                                anchors.centerIn: parent
                                spacing: 8
                                Text { text: "🎵"; font.pixelSize: 14 }
                                Text {
                                    id: trackText
                                    text: "Track: Midnight Cyberpunk Synth"
                                    color: Theme.text
                                    font.pixelSize: 12
                                    font.weight: Font.Bold
                                }
                            }
                        }

                        // Preset Badge
                        Rectangle {
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.margins: 16
                            implicitWidth: prText.implicitWidth + 20
                            implicitHeight: 28
                            radius: Theme.radiusPill
                            color: Qt.rgba(Theme.surface0.r, Theme.surface0.g, Theme.surface0.b, 0.85)

                            Text {
                                id: prText
                                anchors.centerIn: parent
                                text: "Preset: " + root.activePreset
                                color: Theme.pink
                                font.pixelSize: 11
                            }
                        }
                    }
                }
            }

            // Controls & Settings Panel
            Card {
                Layout.preferredWidth: 340
                Layout.preferredHeight: 440

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceM

                    Text {
                        text: "Video Pipeline Config"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading3
                        font.weight: Font.Bold
                    }

                    // Source Audio Selection
                    ColumnLayout {
                        spacing: 4
                        Text { text: "Source Audio Track:"; color: Theme.subtext0; font.pixelSize: 12 }
                        ComboBox {
                            Layout.fillWidth: true
                            model: ["Midnight Cyberpunk Synth (Suno v3.5)", "Neon Rain City Skyline", "Hyperdrive Overdrive (Stems)"]
                        }
                    }

                    // projectM Preset Picker
                    ColumnLayout {
                        spacing: 4
                        Layout.fillHeight: true
                        Text { text: "projectM Preset Library:"; color: Theme.subtext0; font.pixelSize: 12 }

                        ListView {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            clip: true
                            spacing: 4

                            model: [
                                "Milkdrop 2 - Cyber Neon Tunnel",
                                "Milkdrop 2 - Cosmic Fluid Dynamics",
                                "Fractal Pulse Analyzer",
                                "Spectrum Waveform Grid",
                                "Retro Vaporwave Horizon",
                                "Minimalist Circular Spectrum"
                            ]

                            delegate: Rectangle {
                                width: ListView.view.width
                                height: 36
                                radius: Theme.radiusS
                                color: root.activePreset === modelData ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.2) : (pMa.containsMouse ? Theme.surface1 : Theme.surface0)
                                border.color: root.activePreset === modelData ? Theme.mauve : "transparent"

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 10
                                    anchors.rightMargin: 10
                                    Text {
                                        text: modelData
                                        color: root.activePreset === modelData ? Theme.mauve : Theme.text
                                        font.pixelSize: 12
                                        font.weight: root.activePreset === modelData ? Font.Bold : Font.Normal
                                        Layout.fillWidth: true
                                        elide: Text.ElideRight
                                    }
                                }

                                MouseArea {
                                    id: pMa
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: root.activePreset = modelData
                                }
                            }
                        }
                    }

                    // Format & Aspect Ratio
                    ColumnLayout {
                        spacing: 4
                        Text { text: "Output Aspect & Resolution:"; color: Theme.subtext0; font.pixelSize: 12 }

                        RowLayout {
                            Layout.fillWidth: true
                            ComboBox {
                                Layout.fillWidth: true
                                model: ["16:9 Landscape (1080p)", "16:9 4K UltraHD (2160p)", "9:16 Vertical TikTok/Reels (1080x1920)"]
                            }
                            ComboBox {
                                implicitWidth: 80
                                model: ["60 FPS", "30 FPS", "24 FPS"]
                            }
                        }
                    }

                    // FFmpeg Hardware Acceleration Toggle
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "macOS VideoToolbox Accel:"; color: Theme.subtext0; font.pixelSize: 12 }
                        Item { Layout.fillWidth: true }
                        Switch { checked: true }
                    }
                }
            }
        }
    }
}
