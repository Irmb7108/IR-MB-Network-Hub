import QtQuick

Rectangle {
    id: control

    property string label: ""
    property color accent: "#25D8DF"
    property bool selected: false

    signal clicked()

    implicitWidth: 100
    implicitHeight: 36

    radius: 8

    color: mouse.pressed
        ? "#1C414B"
        : mouse.containsMouse
            ? "#123039"
            : selected
                ? "#102D35"
                : "#0B1920"

    border.width: 1

    border.color: selected
        ? accent
        : mouse.containsMouse
            ? "#285461"
            : "#193A43"

    opacity: enabled ? 1.0 : 0.5

    Behavior on color {
        ColorAnimation {
            duration: 130
        }
    }

    Text {
        anchors.centerIn: parent

        text: control.label

        color: mouse.containsMouse || control.selected
            ? control.accent
            : "#DCE6EA"

        font.family: "Google Sans"
        font.pixelSize: 13
        font.weight: Font.Medium

        Behavior on color {
            ColorAnimation {
                duration: 120
            }
        }
    }

    MouseArea {
        id: mouse

        anchors.fill: parent

        hoverEnabled: true

        cursorShape: Qt.PointingHandCursor

        onClicked: control.clicked()
    }
}
