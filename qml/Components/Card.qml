import QtQuick
import QtQuick.Controls
import Theme 1.0

Rectangle {
    id: root

    property color colorBg: Theme.surface0
    property color colorBorder: Qt.rgba(Theme.overlay0.r, Theme.overlay0.g, Theme.overlay0.b, 0.25)
    property color colorHoverBorder: Theme.mauve
    property bool hoverable: true
    property alias mouseArea: mArea
    signal clicked()

    radius: Theme.radiusM
    color: colorBg
    border.color: hoverable && mArea.containsMouse ? colorHoverBorder : colorBorder
    border.width: 1

    Behavior on border.color { ColorAnimation { duration: 150 } }
    Behavior on color { ColorAnimation { duration: 150 } }

    MouseArea {
        id: mArea
        anchors.fill: parent
        hoverEnabled: root.hoverable
        cursorShape: root.hoverable ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: root.clicked()
    }
}
