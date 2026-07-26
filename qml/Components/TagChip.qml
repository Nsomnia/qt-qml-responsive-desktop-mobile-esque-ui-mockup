import QtQuick
import QtQuick.Controls
import Theme 1.0

Rectangle {
    id: root

    property string label: "Tag"
    property bool selected: false
    signal toggled(bool isSelected)

    implicitWidth: chipText.implicitWidth + Theme.spaceM * 2
    implicitHeight: 28
    radius: Theme.radiusPill

    color: selected ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.25) : (ma.containsMouse ? Theme.surface1 : Theme.surface0)
    border.color: selected ? Theme.mauve : (ma.containsMouse ? Theme.overlay0 : Theme.surface2)
    border.width: 1

    Behavior on color { ColorAnimation { duration: 120 } }
    Behavior on border.color { ColorAnimation { duration: 120 } }

    Text {
        id: chipText
        anchors.centerIn: parent
        text: root.label
        color: root.selected ? Theme.mauve : Theme.subtext0
        font.pixelSize: Theme.fontSizeBodySmall
        font.family: Theme.fontFamily
        font.weight: root.selected ? Font.DemiBold : Font.Normal
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            root.selected = !root.selected
            root.toggled(root.selected)
        }
    }
}
