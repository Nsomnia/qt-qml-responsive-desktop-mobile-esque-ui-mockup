import QtQuick
import QtQuick.Layouts
import Theme 1.0

Rectangle {
    id: root

    property int currentIndex: 0
    signal navSelected(int index)

    height: 56
    color: Theme.mantle
    border.color: Qt.rgba(Theme.overlay0.r, Theme.overlay0.g, Theme.overlay0.b, 0.15)
    border.width: 1

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Repeater {
            model: [
                { name: "Suno", icon: "✨" },
                { name: "projectM", icon: "🎬" },
                { name: "Lyrics", icon: "📝" },
                { name: "Library", icon: "🎵" },
                { name: "Settings", icon: "⚙️" }
            ]

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: root.currentIndex === index ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.15) : "transparent"

                ColumnLayout {
                    anchors.centerIn: parent
                    spacing: 2

                    Text {
                        text: modelData.icon
                        font.pixelSize: 18
                        Layout.alignment: Qt.AlignHCenter
                    }

                    Text {
                        text: modelData.name
                        color: root.currentIndex === index ? Theme.mauve : Theme.subtext0
                        font.pixelSize: 10
                        font.family: Theme.fontFamily
                        font.weight: root.currentIndex === index ? Font.Bold : Font.Normal
                        Layout.alignment: Qt.AlignHCenter
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        root.currentIndex = index
                        root.navSelected(index)
                    }
                }
            }
        }
    }
}
