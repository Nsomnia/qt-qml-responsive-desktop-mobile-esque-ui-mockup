import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import Components 1.0

ScrollView {
    id: root
    contentWidth: availableWidth
    clip: true

    property string currentPrompt: ""

    ColumnLayout {
        width: root.availableWidth
        spacing: Theme.spaceL

        // Header Title
        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                spacing: 2
                Text {
                    text: "LLM Lyric Assistant & Verse Editor"
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeHeading2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                }
                Text {
                    text: "AI-assisted lyric crafting, rhyme dictionary, syllable counter & LRC sync export"
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSizeBodySmall
                }
            }

            Item { Layout.fillWidth: true }

            PrimaryButton {
                text: "Export LRC / Markdown"
                icon: "💾"
                onClicked: exportDialog.open()
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spaceL

            // Left Column: AI Assistant Chat & Controls
            Card {
                Layout.preferredWidth: 380
                Layout.preferredHeight: 520

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceM

                    Text {
                        text: "AI Lyric Co-Pilot"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeHeading3
                        font.weight: Font.Bold
                    }

                    // Chat Stream Log
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Theme.radiusM
                        color: Theme.mantle
                        border.color: Theme.surface1

                        ListView {
                            id: chatList
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10
                            clip: true

                            model: ListModel {
                                id: chatModel
                                ListElement { sender: "AI Assistant"; text: "Welcome! Tell me the theme or mood for your song, and I will craft structured verses and choruses with rhyme suggestions." }
                            }

                            delegate: Rectangle {
                                width: chatList.width
                                implicitHeight: chatText.implicitHeight + 20
                                radius: Theme.radiusS
                                color: model.sender === "User" ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.2) : Theme.surface0

                                ColumnLayout {
                                    id: chatText
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 4

                                    Text {
                                        text: model.sender
                                        color: model.sender === "User" ? Theme.mauve : Theme.pink
                                        font.weight: Font.Bold
                                        font.pixelSize: 11
                                    }

                                    Text {
                                        text: model.text
                                        color: Theme.text
                                        font.pixelSize: 13
                                        wrapMode: Text.Wrap
                                        Layout.fillWidth: true
                                    }
                                }
                            }
                        }
                    }

                    // Quick Prompt Suggestions
                    Flow {
                        Layout.fillWidth: true
                        spacing: Theme.spaceS

                        Repeater {
                            model: ["Generate Chorus", "Find Rhymes for Rain", "Add Melancholic Bridge", "Syllable Match"]
                            TagChip {
                                label: modelData
                                onToggled: function() {
                                    chatModel.append({ sender: "User", text: modelData })
                                    aiTimer.start()
                                }
                            }
                        }
                    }

                    // AI Prompt Input
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: Theme.spaceS

                        TextField {
                            id: aiInput
                            Layout.fillWidth: true
                            placeholderText: "Ask LLM assistant..."
                            font.pixelSize: 13
                            onAccepted: sendAiMsg()
                        }

                        IconButton {
                            iconText: "➔"
                            hoverColor: Theme.mauve
                            onClicked: sendAiMsg()
                        }
                    }

                    function sendAiMsg() {
                        if (aiInput.text.length > 0) {
                            chatModel.append({ sender: "User", text: aiInput.text })
                            aiInput.text = ""
                            aiTimer.start()
                        }
                    }

                    Timer {
                        id: aiTimer
                        interval: 1000
                        onTriggered: {
                            chatModel.append({
                                sender: "AI Assistant",
                                text: "Here is a suggested stanza:\n\n[Chorus]\nThrough the neon雨 and digital haze,\nLost in a dark synthetic maze.\nWe hold the flame, we strike the chord,\nA future written line and word."
                            })
                            chatList.positionViewAtEnd()
                        }
                    }
                }
            }

            // Right Column: Full Lyric Editor & Rhyme Inspector
            Card {
                Layout.fillWidth: true
                Layout.preferredHeight: 520

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: Theme.spaceM
                    spacing: Theme.spaceM

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Song Lyrics Editor"
                            color: Theme.text
                            font.pixelSize: Theme.fontSizeHeading3
                            font.weight: Font.Bold
                        }

                        Item { Layout.fillWidth: true }

                        Text {
                            text: "Lines: 16 • Syllables/Line ~ 8-10"
                            color: Theme.subtext0
                            font.pixelSize: Theme.fontSizeCaption
                            font.family: Theme.fontMono
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: Theme.radiusM
                        color: Theme.crust
                        border.color: lyricsEditor.activeFocus ? Theme.mauve : Theme.surface1

                        ScrollView {
                            anchors.fill: parent
                            anchors.margins: 12
                            clip: true

                            TextArea {
                                id: lyricsEditor
                                wrapMode: Text.Wrap
                                font.pixelSize: 14
                                font.family: Theme.fontMono
                                color: Theme.text
                                selectByMouse: true
                                background: null
                                text: "[Verse 1]\nNeon lights reflections on the pavement street\nFading footsteps echo to a heavy synth beat\nShadows flickering under the violet sky\nSearching for answers as the hours drift by\n\n[Chorus]\nThrough the neon rain and digital haze\nLost inside a dark synthetic maze\nWe hold the flame, we strike the chord\nA future written line and word\n\n[Verse 2]\nSilicon hearts pulsing with an electric wire\nBurning up the night with an unquenched fire\nFrequency rises as the bassline drops\nIn this endless rhythm that never stops\n\n[Outro]\nNever stops... fade out..."
                            }
                        }
                    }
                }
            }
        }
    }

    Dialog {
        id: exportDialog
        title: "Export Lyrics"
        standardButtons: Dialog.Ok | Dialog.Cancel
        anchors.centerIn: parent

        ColumnLayout {
            spacing: 12
            Text { text: "Choose export format:"; color: Theme.text }
            RadioButton { text: "LRC Timed Lyrics (.lrc)"; checked: true }
            RadioButton { text: "Markdown Format (.md)" }
            RadioButton { text: "Plain Text (.txt)" }
        }
    }
}
