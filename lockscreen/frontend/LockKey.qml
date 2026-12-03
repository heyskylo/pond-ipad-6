import QtQuick

// One key of the on-screen lock keyboard. Pond-themed, touch-sized.
Rectangle {
    id: key
    property string label: ""
    property real units: 1.0        // width in key-units
    property bool accentKey: false  // submit key
    property bool active: false     // e.g. shift engaged
    signal activated

    readonly property real unit: 62
    width: unit * units + (units - 1) * 8
    height: 60
    radius: 13
    color: mouse.pressed ? "#ff9f67"
         : accentKey ? "#7a3c18"
         : active ? "#5a4326"
         : "#2a2016"
    border.width: 1
    border.color: mouse.pressed ? "#ffb784" : Qt.rgba(1, 1, 1, 0.06)

    Behavior on color { ColorAnimation { duration: 70 } }
    scale: mouse.pressed ? 0.95 : 1.0
    Behavior on scale { NumberAnimation { duration: 70; easing.type: Easing.OutCubic } }

    Text {
        anchors.centerIn: parent
        text: key.label
        color: mouse.pressed ? "#211a10" : (key.accentKey ? "#ffd9bf" : "#ece0cc")
        font.pixelSize: key.label.length > 1 ? 18 : 22
        font.family: "Onest"
        font.weight: Font.Medium
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        onClicked: key.activated()
    }
}
