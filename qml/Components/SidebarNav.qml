import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0

Rectangle {
    id: root

    property int currentIndex: 0
    property bool collapsed: false
    signal navSelected(int index)

    width: collapsed ? 68 : 230
    color: Theme.mantle
    border.color: Qt.rgba(Theme.overlay0.r, Theme.overlay0.g, Theme.overlay0.b, 0.15)
    border.width: 1

    Behavior on width { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spaceM
        spacing: Theme.spaceM

        // App Branding / Logo Header
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spaceS

            Rectangle {
                width: 36
                height: 36
                radius: Theme.radiusM
                gradient: Gradient {
                    GradientStop { position: 0.0; color: Theme.mauve }
                    GradientStop { position: 1.0; color: Theme.pink }
                }

                Text {
                    anchors.centerIn: parent
                    text: "S"
                    color: Theme.crust
                    font.pixelSize: 20
                    font.weight: Font.Black
                    font.family: Theme.fontFamily
                }
            }

            ColumnLayout {
                visible: !root.collapsed
                spacing: 0

                Text {
                    text: "Suno Studio"
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeHeading2
                    font.family: Theme.fontFamily
                    font.weight: Font.Bold
                }

                Text {
                    text: "Suite v2.4 • Catppuccin"
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSizeCaption
                    font.family: Theme.fontFamily
                }
            }

            Item { Layout.fillWidth: true }

            IconButton {
                iconText: root.collapsed ? "➔" : "⬅"
                iconSize: 12
                onClicked: root.collapsed = !root.collapsed
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: Qt.rgba(Theme.overlay0.r, Theme.overlay0.g, Theme.overlay0.b, 0.15)
        }

        // Nav List
        ListView {
            id: navList
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 6
            interactive: false

            model: ListModel {
                ListElement { name: "Suno AI Studio"; icon: "✨"; badge: "v3.5" }
                ListElement { name: "projectM Video"; icon: "🎬"; badge: "FFmpeg" }
                ListElement { name: "LLM Lyrics"; icon: "📝"; badge: "AI" }
                ListElement { name: "Media Library"; icon: "🎵"; badge: "" }
                ListElement { name: "Settings & Controls"; icon: "⚙️"; badge: "" }
            }

            delegate: Rectangle {
                id: itemRect
                width: navList.width
                height: 44
                radius: Theme.radiusS
                color: root.currentIndex === index ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.18) : (navMa.containsMouse ? Theme.surface0 : "transparent")
                border.color: root.currentIndex === index ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.4) : "transparent"
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    spacing: 12

                    Text {
                        text: model.icon
                        font.pixelSize: 18
                        Layout.alignment: Qt.AlignVCenter
                    }

                    Text {
                        visible: !root.collapsed
                        text: model.name
                        color: root.currentIndex === index ? Theme.mauve : (navMa.containsMouse ? Theme.text : Theme.subtext0)
                        font.pixelSize: Theme.fontSizeBody
                        font.family: Theme.fontFamily
                        font.weight: root.currentIndex === index ? Font.Bold : Font.Medium
                        Layout.fillWidth: true
                    }

                    Rectangle {
                        visible: !root.collapsed && model.badge !== ""
                        implicitWidth: badgeText.implicitWidth + 8
                        implicitHeight: 18
                        radius: 9
                        color: root.currentIndex === index ? Theme.mauve : Theme.surface1

                        Text {
                            id: badgeText
                            anchors.centerIn: parent
                            text: model.badge
                            color: root.currentIndex === index ? Theme.crust : Theme.subtext1
                            font.pixelSize: 10
                            font.weight: Font.Bold
                            font.family: Theme.fontFamily
                        }
                    }
                }

                MouseArea {
                    id: navMa
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        root.currentIndex = index
                        root.navSelected(index)
                    }
                }
            }
        }

        // Footer Engine Status
        Rectangle {
            visible: !root.collapsed
            Layout.fillWidth: true
            height: 60
            radius: Theme.radiusM
            color: Theme.surface0

            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8

                Rectangle {
                    width: 10
                    height: 10
                    radius: 5
                    color: Theme.green
                }

                ColumnLayout {
                    spacing: 0
                    Layout.fillWidth: true

                    Text {
                        text: "Engine Active"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeBodySmall
                        font.weight: Font.Bold
                        font.family: Theme.fontFamily
                    }

                    Text {
                        text: "Suno v3.5 • projectM 3.1"
                        color: Theme.subtext0
                        font.pixelSize: Theme.fontSizeCaption
                        font.family: Theme.fontFamily
                    }
                }
            }
        }
    }
}
