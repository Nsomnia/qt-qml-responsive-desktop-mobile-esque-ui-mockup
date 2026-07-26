import QtQuick
import QtQuick.Controls
import Theme 1.0

Rectangle {
    id: root

    property string text: "Button"
    property string icon: ""
    property color bgGradientStart: Theme.mauve
    property color bgGradientEnd: Theme.pink
    property color textColor: Theme.crust
    property bool loading: false
    signal clicked()

    implicitWidth: contentRow.implicitWidth + Theme.spaceL * 2
    implicitHeight: 40
    radius: Theme.radiusM

    gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0.0; color: ma.pressed ? Qt.darker(root.bgGradientStart, 1.2) : (ma.containsMouse ? Qt.lighter(root.bgGradientStart, 1.1) : root.bgGradientStart) }
        GradientStop { position: 1.0; color: ma.pressed ? Qt.darker(root.bgGradientEnd, 1.2) : (ma.containsMouse ? Qt.lighter(root.bgGradientEnd, 1.1) : root.bgGradientEnd) }
    }

    scale: ma.pressed ? 0.96 : (ma.containsMouse ? 1.02 : 1.0)
    Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }

    Row {
        id: contentRow
        anchors.centerIn: parent
        spacing: Theme.spaceS

        Text {
            visible: root.icon !== "" && !root.loading
            text: root.icon
            color: root.textColor
            font.pixelSize: Theme.fontSizeHeading3
            font.family: Theme.fontFamily
            anchors.verticalCenter: parent.verticalCenter
        }

        BusyIndicator {
            visible: root.loading
            width: 20
            height: 20
            anchors.verticalCenter: parent.verticalCenter
            running: root.loading
        }

        Text {
            text: root.loading ? "Processing..." : root.text
            color: root.textColor
            font.pixelSize: Theme.fontSizeBody
            font.family: Theme.fontFamily
            font.weight: Font.Bold
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        id: ma
        anchors.fill: parent
        hoverEnabled: true
        enabled: !root.loading
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
