import QtQuick
import QtQuick.Controls
import Theme 1.0

Rectangle {
    id: root

    property string iconText: "★"
    property color iconColor: Theme.subtext1
    property color hoverColor: Theme.mauve
    property color activeBg: Theme.surface1
    property real iconSize: 16
    property bool active: false
    signal clicked()

    implicitWidth: 36
    implicitHeight: 36
    radius: Theme.radiusS
    color: active ? activeBg : (ma.containsMouse ? Qt.rgba(Theme.surface1.r, Theme.surface1.g, Theme.surface1.b, 0.6) : "transparent")

    Behavior on color { ColorAnimation { duration: 150 } }
    scale: ma.pressed ? 0.94 : (ma.containsMouse ? 1.05 : 1.0)
    Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }

    Text {
        anchors.centerIn: parent
        text: root.iconText
        color: root.active ? Theme.mauve : (ma.containsMouse ? root.hoverColor : root.iconColor)
        font.pixelSize: root.iconSize
        font.family: Theme.fontFamily
        font.weight: Font.Bold
        Behavior on color { ColorAnimation { duration: 150 } }
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
