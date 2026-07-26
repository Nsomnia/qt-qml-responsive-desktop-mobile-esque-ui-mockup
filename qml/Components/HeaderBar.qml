import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0

Rectangle {
    id: root

    property string viewTitle: "Suno AI Music Generation"
    property bool isMobile: false
    signal toggleMobilePreview()

    height: 52
    color: Theme.base
    border.color: Qt.rgba(Theme.overlay0.r, Theme.overlay0.g, Theme.overlay0.b, 0.15)
    border.width: 1

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.spaceM
        anchors.rightMargin: Theme.spaceM
        spacing: Theme.spaceM

        Text {
            text: root.viewTitle
            color: Theme.text
            font.pixelSize: Theme.fontSizeHeading2
            font.family: Theme.fontFamily
            font.weight: Font.Bold
            Layout.alignment: Qt.AlignVCenter
        }

        Item { Layout.fillWidth: true }

        // Quick Search Field
        Rectangle {
            Layout.preferredWidth: root.isMobile ? 130 : 220
            Layout.preferredHeight: 32
            radius: Theme.radiusS
            color: Theme.surface0
            border.color: searchInput.activeFocus ? Theme.mauve : Theme.surface1

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 8
                spacing: 6

                Text {
                    text: "🔍"
                    font.pixelSize: 12
                    color: Theme.overlay0
                }

                TextInput {
                    id: searchInput
                    Layout.fillWidth: true
                    text: ""
                    color: Theme.text
                    font.pixelSize: Theme.fontSizeBodySmall
                    font.family: Theme.fontFamily
                    clip: true
                    
                    Text {
                        text: "Search tracks, prompts..."
                        color: Theme.overlay0
                        font.pixelSize: Theme.fontSizeBodySmall
                        font.family: Theme.fontFamily
                        visible: searchInput.text === "" && !searchInput.activeFocus
                    }
                }
            }
        }

        // Catppuccin Dark Theme Indicator
        Rectangle {
            implicitWidth: themeTagRow.implicitWidth + 12
            implicitHeight: 28
            radius: Theme.radiusPill
            color: Theme.crust
            border.color: Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.3)

            Row {
                id: themeTagRow
                anchors.centerIn: parent
                spacing: 6

                Rectangle {
                    width: 8
                    height: 8
                    radius: 4
                    color: Theme.mauve
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    text: "Catppuccin Mocha"
                    color: Theme.subtext0
                    font.pixelSize: 11
                    font.family: Theme.fontFamily
                    font.weight: Font.Medium
                }
            }
        }

        // Mobile/Desktop Simulation Toggle Button
        IconButton {
            iconText: root.isMobile ? "💻" : "📱"
            hoverColor: Theme.pink
            onClicked: root.toggleMobilePreview()
            ToolTip.visible: ma.containsMouse
            ToolTip.text: root.isMobile ? "Switch to Desktop View" : "Simulate Mobile View"
        }
    }
}
