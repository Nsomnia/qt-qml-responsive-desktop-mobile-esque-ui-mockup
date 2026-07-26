import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import Components 1.0

ScrollView {
    id: root
    contentWidth: availableWidth
    clip: true

    ColumnLayout {
        width: root.availableWidth
        spacing: Theme.spaceL

        // Header Title
        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                spacing: 2
                Text {
                    text: "Settings & Controls Window"
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeHeading2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                }
                Text {
                    text: "Configure API integration, FFmpeg paths, projectM rendering, audio devices & hotkeys"
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSizeBodySmall
                }
            }

            Item { Layout.fillWidth: true }

            PrimaryButton {
                text: "Save All Preferences"
                icon: "💾"
                onClicked: saveBanner.visible = true
            }
        }

        // Save confirmation toast
        Rectangle {
            id: saveBanner
            visible: false
            Layout.fillWidth: true
            height: 40
            radius: Theme.radiusS
            color: Qt.rgba(Theme.green.r, Theme.green.g, Theme.green.b, 0.2)
            border.color: Theme.green

            RowLayout {
                anchors.centerIn: parent
                Text { text: "✓ Preferences saved successfully!"; color: Theme.green; font.weight: Font.Bold }
            }

            Timer {
                running: saveBanner.visible
                interval: 3000
                onTriggered: saveBanner.visible = false
            }
        }

        // Grid of Settings Categories
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.spaceM

            // Category 1: API & Cloud Services
            Card {
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceM

                    Text {
                        text: "🔑 API Keys & Suno Engine Integration"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading3
                        font.weight: Font.Bold
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: Theme.spaceM

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: "Suno AI API Token / Endpoint:"; color: Theme.subtext0; font.pixelSize: 12 }
                            TextField {
                                id: sunoKey
                                Layout.fillWidth: true
                                text: "sk-suno-v3-982f...a41b"
                                echoMode: TextInput.Password
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: "LLM Lyric Assistant API (Ollama / OpenAI):"; color: Theme.subtext0; font.pixelSize: 12 }
                            TextField {
                                id: llmKey
                                Layout.fillWidth: true
                                text: "http://localhost:11434 (Ollama Local)"
                            }
                        }
                    }
                }
            }

            // Category 2: Media Processing & FFmpeg Engine
            Card {
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceM

                    Text {
                        text: "🎬 FFmpeg & projectM Engine Paths"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading3
                        font.weight: Font.Bold
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: Theme.spaceM

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: "FFmpeg Executable Binary:"; color: Theme.subtext0; font.pixelSize: 12 }
                            RowLayout {
                                TextField {
                                    Layout.fillWidth: true
                                    text: "/opt/homebrew/bin/ffmpeg"
                                }
                                PrimaryButton { text: "Browse"; implicitHeight: 36; implicitWidth: 80 }
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: "projectM Milkdrop Presets Directory:"; color: Theme.subtext0; font.pixelSize: 12 }
                            RowLayout {
                                TextField {
                                    Layout.fillWidth: true
                                    text: "/usr/local/share/projectM/presets"
                                }
                                PrimaryButton { text: "Browse"; implicitHeight: 36; implicitWidth: 80 }
                            }
                        }
                    }
                }
            }

            // Category 3: Audio Hardware & Output
            Card {
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceM

                    Text {
                        text: "🔊 Audio Hardware & Monitoring"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading3
                        font.weight: Font.Bold
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: Theme.spaceM

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: "Audio Output Device:"; color: Theme.subtext0; font.pixelSize: 12 }
                            ComboBox {
                                Layout.fillWidth: true
                                model: ["MacBook Pro Speakers (CoreAudio)", "External Headphones (3.5mm)", "Universal Audio Apollo Twin", "BlackHole 2ch (Virtual Router)"]
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: "Sample Rate & Buffer Size:"; color: Theme.subtext0; font.pixelSize: 12 }
                            ComboBox {
                                Layout.fillWidth: true
                                model: ["48,000 Hz • 256 samples", "44,100 Hz • 512 samples", "96,000 Hz • 128 samples"]
                            }
                        }
                    }
                }
            }

            // Category 4: Hotkeys & Keyboard Shortcuts
            Card {
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceS

                    Text {
                        text: "⌨️ Keyboard Shortcuts & Quick Controls"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading3
                        font.weight: Font.Bold
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Spacebar"; font.family: Theme.fontMono; color: Theme.mauve; font.weight: Font.Bold; Layout.preferredWidth: 140 }
                        Text { text: "Play / Pause Audio Track"; color: Theme.subtext0 }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "⌘ + G"; font.family: Theme.fontMono; color: Theme.mauve; font.weight: Font.Bold; Layout.preferredWidth: 140 }
                        Text { text: "Trigger New Suno Music Generation"; color: Theme.subtext0 }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "⌘ + R"; font.family: Theme.fontMono; color: Theme.mauve; font.weight: Font.Bold; Layout.preferredWidth: 140 }
                        Text { text: "Start projectM Video Synthesis"; color: Theme.subtext0 }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "⌘ + L"; font.family: Theme.fontMono; color: Theme.mauve; font.weight: Font.Bold; Layout.preferredWidth: 140 }
                        Text { text: "Open LLM Lyrics Co-Pilot"; color: Theme.subtext0 }
                    }
                }
            }
        }
    }
}
