import QtQuick

// On-screen QWERTY keyboard embedded in the lock surface. A standalone keyboard
// (wvkbd) cannot overlay a WlSessionLock surface, so the lockscreen must carry
// its own. Feeds inputContext.currentText (which syncs to the hidden password
// field) and calls inputContext.submit() to authenticate.
Item {
    id: kb

    // root.controller from Screen.qml: has `currentText` and `submit()`.
    required property var inputContext
    property int maximumLength: 32767
    property bool shift: false

    readonly property var rows: [
        "1234567890",
        "qwertyuiop",
        "asdfghjkl",
        "zxcvbnm"
    ]

    implicitWidth: col.implicitWidth + 28
    implicitHeight: col.implicitHeight + 24

    function insert(ch) {
        if (inputContext.currentText.length >= maximumLength)
            return;
        inputContext.currentText = inputContext.currentText + ch;
    }
    function backspace() {
        inputContext.currentText = inputContext.currentText.slice(0, -1);
    }

    Rectangle {
        anchors.fill: parent
        radius: 24
        color: Qt.rgba(0.10, 0.08, 0.04, 0.80)
        border.width: 1
        border.color: Qt.rgba(1, 1, 1, 0.07)
    }

    Column {
        id: col
        anchors.centerIn: parent
        spacing: 8

        Repeater {
            model: kb.rows
            Row {
                id: rowItem
                required property string modelData
                spacing: 8
                anchors.horizontalCenter: parent.horizontalCenter
                Repeater {
                    model: rowItem.modelData.length
                    LockKey {
                        required property int index
                        readonly property string ch: kb.shift
                            ? rowItem.modelData[index].toUpperCase()
                            : rowItem.modelData[index]
                        label: ch
                        onActivated: kb.insert(ch)
                    }
                }
            }
        }

        // Shift · space · backspace · submit
        Row {
            spacing: 8
            anchors.horizontalCenter: parent.horizontalCenter
            LockKey { label: "⇧"; units: 1.6; active: kb.shift; onActivated: kb.shift = !kb.shift }
            LockKey { label: "space"; units: 4.6; onActivated: kb.insert(" ") }
            LockKey { label: "⌫"; units: 1.6; onActivated: kb.backspace() }
            LockKey { label: "↵"; units: 2.0; accentKey: true; onActivated: kb.inputContext.submit() }
        }
    }
}
