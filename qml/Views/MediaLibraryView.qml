import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import Components 1.0

ScrollView {
    id: root
    contentWidth: availableWidth
    clip: true

    property bool isGridView: true

    ColumnLayout {
        width: root.availableWidth
        spacing: Theme.spaceL

        // Header Controls
        RowLayout {
            Layout.fillWidth: true

            ColumnLayout {
                spacing: 2
                Text {
                    text: "Media Library & Asset Manager"
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeHeading2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                }
                Text {
                    text: "Organize Suno creations, extracted stems, projectM render outputs & metadata"
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSizeBodySmall
                }
            }

            Item { Layout.fillWidth: true }

            // Grid / List View Switcher
            RowLayout {
                spacing: 4
                IconButton {
                    iconText: "🔲"
                    active: root.isGridView
                    onClicked: root.isGridView = true
                }
                IconButton {
                    iconText: "☰"
                    active: !root.isGridView
                    onClicked: root.isGridView = false
                }
            }
        }

        // Filter Bar & Search
        Card {
            Layout.fillWidth: true
            Layout.preferredHeight: 56

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: Theme.spaceM
                anchors.rightMargin: Theme.spaceM
                spacing: Theme.spaceM

                Text { text: "Filter:"; color: Theme.subtext0; font.weight: Font.Bold }

                TagChip { label: "All Items"; selected: true }
                TagChip { label: "Suno Tracks" }
                TagChip { label: "projectM Videos" }
                TagChip { label: "Extracted Stems" }
                TagChip { label: "Favorites ❤️" }

                Item { Layout.fillWidth: true }

                Text { text: "Total Assets: 24 (1.8 GB)"; color: Theme.overlay1; font.pixelSize: 12 }
            }
        }

        // Media Grid View
        GridView {
            visible: root.isGridView
            Layout.fillWidth: true
            Layout.preferredHeight: 480
            cellWidth: 260
            cellHeight: 220
            clip: true

            model: ListModel {
                ListElement { title: "Midnight Cyberpunk Synth"; type: "Suno Audio"; duration: "03:42"; bpm: "124"; key: "Am"; date: "Today" }
                ListElement { title: "Neon Rain City Skyline"; type: "Suno Audio"; duration: "02:50"; bpm: "98"; key: "F#m"; date: "Yesterday" }
                ListElement { title: "Milkdrop Cyber Tunnel Video"; type: "projectM Video"; duration: "03:42"; bpm: "124"; key: "HD 60FPS"; date: "Today" }
                ListElement { title: "Midnight Synth (Vocal Stem)"; type: "Stem File"; duration: "03:42"; bpm: "124"; key: "WAV 24bit"; date: "Today" }
                ListElement { title: "Midnight Synth (Bass Stem)"; type: "Stem File"; duration: "03:42"; bpm: "124"; key: "WAV 24bit"; date: "Today" }
                ListElement { title: "Hyperdrive Overdrive"; type: "Suno Audio"; duration: "04:10"; bpm: "140"; key: "Dm"; date: "3 days ago" }
            }

            delegate: Item {
                width: 248
                height: 208

                Card {
                    anchors.fill: parent

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 8

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 90
                            radius: Theme.radiusS
                            color: model.type === "projectM Video" ? Theme.crust : Theme.surface1

                            Text {
                                anchors.centerIn: parent
                                text: model.type === "projectM Video" ? "🎬" : (model.type === "Stem File" ? "🎛" : "🎵")
                                font.pixelSize: 32
                            }

                            Rectangle {
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.margins: 6
                                implicitWidth: typeTag.implicitWidth + 8
                                implicitHeight: 18
                                radius: 4
                                color: Qt.rgba(Theme.mantle.r, Theme.mantle.g, Theme.mantle.b, 0.8)

                                Text {
                                    id: typeTag
                                    anchors.centerIn: parent
                                    text: model.type
                                    color: Theme.mauve
                                    font.pixelSize: 10
                                    font.weight: Font.Bold
                                }
                            }
                        }

                        Text {
                            text: model.title
                            color: Theme.text
                            font.weight: Font.Bold
                            font.pixelSize: 13
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: model.bpm + " BPM • " + model.key; color: Theme.subtext0; font.pixelSize: 11 }
                            Item { Layout.fillWidth: true }
                            Text { text: model.duration; color: Theme.overlay1; font.pixelSize: 11; font.family: Theme.fontMono }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 4
                            IconButton { iconText: "▶"; iconSize: 12; hoverColor: Theme.green }
                            IconButton { iconText: "📝"; iconSize: 12; hoverColor: Theme.teal }
                            Item { Layout.fillWidth: true }
                            IconButton { iconText: "⬇"; iconSize: 12; hoverColor: Theme.yellow }
                        }
                    }
                }
            }
        }

        // Media List View
        Card {
            visible: !root.isGridView
            Layout.fillWidth: true
            Layout.preferredHeight: 400

            ListView {
                anchors.fill: parent
                anchors.margins: Theme.spaceM
                clip: true
                spacing: 6

                model: ListModel {
                    ListElement { title: "Midnight Cyberpunk Synth"; type: "Suno Audio"; duration: "03:42"; bpm: "124"; key: "Am"; date: "Today" }
                    ListElement { title: "Neon Rain City Skyline"; type: "Suno Audio"; duration: "02:50"; bpm: "98"; key: "F#m"; date: "Yesterday" }
                    ListElement { title: "Milkdrop Cyber Tunnel Video"; type: "projectM Video"; duration: "03:42"; bpm: "124"; key: "HD 60FPS"; date: "Today" }
                    ListElement { title: "Midnight Synth (Vocal Stem)"; type: "Stem File"; duration: "03:42"; bpm: "124"; key: "WAV 24bit"; date: "Today" }
                }

                delegate: Rectangle {
                    width: ListView.view.width
                    height: 48
                    radius: Theme.radiusS
                    color: Theme.surface0

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12
                        spacing: 16

                        Text { text: model.type === "projectM Video" ? "🎬" : "🎵"; font.pixelSize: 16 }

                        Text {
                            text: model.title
                            color: Theme.text
                            font.weight: Font.Bold
                            font.pixelSize: 13
                            Layout.preferredWidth: 220
                            elide: Text.ElideRight
                        }

                        Text {
                            text: model.type
                            color: Theme.mauve
                            font.pixelSize: 12
                            Layout.preferredWidth: 120
                        }

                        Text {
                            text: model.bpm + " BPM | " + model.key
                            color: Theme.subtext0
                            font.pixelSize: 12
                            Layout.fillWidth: true
                        }

                        Text {
                            text: model.duration
                            color: Theme.overlay1
                            font.pixelSize: 12
                            font.family: Theme.fontMono
                        }

                        IconButton { iconText: "▶"; hoverColor: Theme.green }
                        IconButton { iconText: "⚙️"; hoverColor: Theme.mauve }
                    }
                }
            }
        }
    }
}
