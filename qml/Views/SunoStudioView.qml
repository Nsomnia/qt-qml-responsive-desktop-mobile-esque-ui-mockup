import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import Components 1.0

ScrollView {
    id: root
    contentWidth: availableWidth
    clip: true

    property bool isGenerating: false

    signal playTrack(string title, string style)
    signal sendToProjectM(string title)
    signal sendToLyrics(string prompt)

    ColumnLayout {
        width: root.availableWidth
        spacing: Theme.spaceL

        // Top Banner / Controls
        Card {
            Layout.fillWidth: true
            Layout.preferredHeight: promptCol.implicitHeight + Theme.spaceL * 2

            ColumnLayout {
                id: promptCol
                anchors.fill: parent
                anchors.margins: Theme.spaceL
                spacing: Theme.spaceM

                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        text: "Create New Music Track"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading2
                        font.family: Theme.fontFamily
                        font.weight: Font.Bold
                    }

                    Item { Layout.fillWidth: true }

                    // Model & Mode Selectors
                    RowLayout {
                        spacing: Theme.spaceS

                        Text {
                            text: "Model:"
                            color: Theme.subtext0
                            font.pixelSize: Theme.fontSizeBodySmall
                        }

                        ComboBox {
                            model: ["Suno v3.5 (Latest)", "Suno v3.0", "Custom Fine-Tune v2"]
                            implicitWidth: 160
                            implicitHeight: 32
                        }

                        CheckBox {
                            id: instCheck
                            text: "Instrumental Only"
                            checked: false
                        }
                    }
                }

                // Prompt Input Box
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 90
                    radius: Theme.radiusM
                    color: Theme.base
                    border.color: promptArea.activeFocus ? Theme.mauve : Theme.surface1

                    TextArea {
                        id: promptArea
                        anchors.fill: parent
                        anchors.margins: 10
                        wrapMode: Text.Wrap
                        placeholderText: "Describe the vibe, genre, instruments, mood... e.g. An energetic 80s synthwave track with heavy baseline, analog synths, crisp gated snare, driving dark cyberpunk atmosphere"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeBody
                        font.family: Theme.fontFamily
                        background: null
                    }
                }

                // Style Quick Tags
                RowLayout {
                    Layout.fillWidth: true
                    spacing: Theme.spaceS

                    Text {
                        text: "Vibe Tags:"
                        color: Theme.overlay1
                        font.pixelSize: Theme.fontSizeCaption
                        font.weight: Font.Bold
                    }

                    Flow {
                        Layout.fillWidth: true
                        spacing: Theme.spaceS

                        Repeater {
                            model: ["Synthwave", "Cyberpunk", "Dark Ambient", "Orchestral Hybrid", "Lo-Fi Beats", "Hard Rock", "Future Bass"]
                            TagChip {
                                label: modelData
                                onToggled: function(isSelected) {
                                    if (isSelected) {
                                        if (promptArea.text.length > 0 && !promptArea.text.endsWith(", ")) promptArea.text += ", "
                                        promptArea.text += modelData
                                    }
                                }
                            }
                        }
                    }
                }

                // Custom Lyrics Prompt Panel
                Rectangle {
                    visible: !instCheck.checked
                    Layout.fillWidth: true
                    Layout.preferredHeight: lyricsCol.implicitHeight + 20
                    radius: Theme.radiusS
                    color: Qt.rgba(Theme.surface0.r, Theme.surface0.g, Theme.surface0.b, 0.5)
                    border.color: Theme.surface1

                    ColumnLayout {
                        id: lyricsCol
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        RowLayout {
                            Layout.fillWidth: true
                            Text {
                                text: "Lyrics Prompt (Optional)"
                                color: Theme.subtext1
                                font.pixelSize: Theme.fontSizeBodySmall
                                font.weight: Font.Bold
                            }
                            Item { Layout.fillWidth: true }
                            PrimaryButton {
                                text: "Generate with LLM"
                                icon: "⚡"
                                implicitHeight: 28
                                onClicked: root.sendToLyrics(promptArea.text)
                            }
                        }

                        TextArea {
                            id: customLyricsInput
                            Layout.fillWidth: true
                            implicitHeight: 60
                            placeholderText: "[Verse 1]\nNeon lights in the rain...\n[Chorus]\nTake me to the cyber city..."
                            color: Theme.text
                            font.pixelSize: Theme.fontSizeBodySmall
                            font.family: Theme.fontMono
                            background: null
                        }
                    }
                }

                // Action Bar
                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        text: "Credits Remaining: 480 / 500"
                        color: Theme.subtext0
                        font.pixelSize: Theme.fontSizeCaption
                    }

                    Item { Layout.fillWidth: true }

                    PrimaryButton {
                        text: "Generate Tracks (2 Variations)"
                        icon: "✨"
                        loading: root.isGenerating
                        onClicked: {
                            root.isGenerating = true
                            genTimer.start()
                        }
                    }

                    Timer {
                        id: genTimer
                        interval: 2500
                        onTriggered: {
                            root.isGenerating = false
                            historyModel.insert(0, {
                                title: promptArea.text.length > 20 ? promptArea.text.substring(0, 24) + "..." : "Neon Retrowave Track",
                                style: "Synthwave / Cyberpunk",
                                duration: "03:15",
                                isFavorite: false,
                                date: "Just now"
                            })
                        }
                    }
                }
            }
        }

        // Generated Results Stream Section
        Text {
            text: "Generated Variations & Stream"
            color: Theme.text
            font.pixelSize: Theme.fontSizeHeading2
            font.family: Theme.fontFamily
            font.weight: Font.Bold
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spaceM

            // Track Card 1
            Card {
                Layout.fillWidth: true
                Layout.preferredHeight: 210

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceS

                    RowLayout {
                        Layout.fillWidth: true
                        Rectangle {
                            width: 32
                            height: 32
                            radius: 6
                            color: Theme.mauve
                            Text { anchors.centerIn: parent; text: "V1"; color: Theme.crust; font.weight: Font.Bold }
                        }
                        ColumnLayout {
                            spacing: 0
                            Text { text: "Midnight Cyberpunk Synth"; color: Theme.text; font.weight: Font.Bold; font.pixelSize: 15 }
                            Text { text: "Synthwave • Darksynth • 124 BPM"; color: Theme.subtext0; font.pixelSize: 12 }
                        }
                        Item { Layout.fillWidth: true }
                        IconButton { iconText: "❤️"; hoverColor: Theme.red }
                    }

                    WaveformVisualizer {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        isPlaying: true
                        barColor: Theme.mauve
                        secondaryColor: Theme.pink
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        IconButton {
                            iconText: "▶ Play Track"
                            implicitWidth: 100
                            hoverColor: Theme.green
                            onClicked: root.playTrack("Midnight Cyberpunk Synth", "Synthwave / Darksynth")
                        }
                        IconButton {
                            iconText: "🎬 projectM Video"
                            implicitWidth: 130
                            hoverColor: Theme.teal
                            onClicked: root.sendToProjectM("Midnight Cyberpunk Synth")
                        }
                        Item { Layout.fillWidth: true }
                        IconButton { iconText: "🎛 Stems"; hoverColor: Theme.blue }
                        IconButton { iconText: "⬇ Download"; hoverColor: Theme.yellow }
                    }
                }
            }

            // Track Card 2
            Card {
                Layout.fillWidth: true
                Layout.preferredHeight: 210

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceS

                    RowLayout {
                        Layout.fillWidth: true
                        Rectangle {
                            width: 32
                            height: 32
                            radius: 6
                            color: Theme.pink
                            Text { anchors.centerIn: parent; text: "V2"; color: Theme.crust; font.weight: Font.Bold }
                        }
                        ColumnLayout {
                            spacing: 0
                            Text { text: "Neon Rain City Skyline"; color: Theme.text; font.weight: Font.Bold; font.pixelSize: 15 }
                            Text { text: "Ambient Melodic Synth • 98 BPM"; color: Theme.subtext0; font.pixelSize: 12 }
                        }
                        Item { Layout.fillWidth: true }
                        IconButton { iconText: "🤍"; hoverColor: Theme.red }
                    }

                    WaveformVisualizer {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        isPlaying: false
                        barColor: Theme.pink
                        secondaryColor: Theme.peach
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        IconButton {
                            iconText: "▶ Play Track"
                            implicitWidth: 100
                            hoverColor: Theme.green
                            onClicked: root.playTrack("Neon Rain City Skyline", "Ambient Melodic Synth")
                        }
                        IconButton {
                            iconText: "🎬 projectM Video"
                            implicitWidth: 130
                            hoverColor: Theme.teal
                            onClicked: root.sendToProjectM("Neon Rain City Skyline")
                        }
                        Item { Layout.fillWidth: true }
                        IconButton { iconText: "🎛 Stems"; hoverColor: Theme.blue }
                        IconButton { iconText: "⬇ Download"; hoverColor: Theme.yellow }
                    }
                }
            }
        }

        // Generation History Table / List
        Card {
            Layout.fillWidth: true
            Layout.preferredHeight: 260

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: Theme.spaceM
                spacing: Theme.spaceS

                Text {
                    text: "Recent Generation History"
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeHeading3
                    font.weight: Font.Bold
                }

                ListView {
                    id: historyList
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true
                    spacing: 4

                    model: ListModel {
                        id: historyModel
                        ListElement { title: "Hyperdrive Overdrive"; style: "Cyberpunk / Industrial"; duration: "02:48"; isFavorite: true; date: "10 mins ago" }
                        ListElement { title: "Starlight Reverie"; style: "Lo-Fi Synth Chill"; duration: "03:12"; isFavorite: false; date: "1 hour ago" }
                        ListElement { title: "Epic Orchestral Drop"; style: "Hybrid Trailer Score"; duration: "04:05"; isFavorite: true; date: "Yesterday" }
                    }

                    delegate: Rectangle {
                        width: historyList.width
                        height: 42
                        radius: Theme.radiusS
                        color: hMa.containsMouse ? Theme.surface1 : Theme.surface0

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12
                            spacing: 12

                            Text { text: "🎵"; font.pixelSize: 14 }

                            Text {
                                text: model.title
                                color: Theme.text
                                font.weight: Font.Bold
                                font.pixelSize: 13
                                Layout.preferredWidth: 200
                                elide: Text.ElideRight
                            }

                            Text {
                                text: model.style
                                color: Theme.subtext0
                                font.pixelSize: 12
                                Layout.fillWidth: true
                                elide: Text.ElideRight
                            }

                            Text {
                                text: model.duration
                                color: Theme.overlay1
                                font.pixelSize: 11
                                font.family: Theme.fontMono
                            }

                            Text {
                                text: model.date
                                color: Theme.overlay0
                                font.pixelSize: 11
                            }

                            IconButton {
                                iconText: model.isFavorite ? "❤️" : "🤍"
                                iconSize: 12
                            }
                        }

                        MouseArea {
                            id: hMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.playTrack(model.title, model.style)
                        }
                    }
                }
            }
        }
    }
}
