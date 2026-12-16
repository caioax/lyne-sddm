import QtQuick
import QtQuick.Controls.Basic
import ".."

// Hover hint, drawn like the lyne-dots QsToolTip. Put it in the target:
// `Tip { text: qsTr("Reboot"); shown: mouse.containsMouse }`
ToolTip {
    id: root

    property bool shown: false

    visible: shown && text !== ""
    delay: Tokens.animDurationLong
    padding: Tokens.padding
    topPadding: Math.round(Tokens.padding * 0.75)
    bottomPadding: topPadding
    // Above the target, kept inside the window by the margins
    y: -implicitHeight - Math.round(Tokens.padding / 2)
    margins: Tokens.spacing

    enter: Transition {
        NumberAnimation {
            property: "opacity"
            from: 0
            to: 1
            duration: Tokens.animDurationShort
        }
    }
    exit: Transition {
        NumberAnimation {
            property: "opacity"
            from: 1
            to: 0
            duration: Tokens.animDurationShort
        }
    }

    background: Rectangle {
        radius: Tokens.radius
        color: Tokens.barColor
        border.width: 1
        border.color: Tokens.surface2Color
    }

    contentItem: Text {
        text: root.text
        font.family: Tokens.font
        font.pixelSize: Tokens.fontSizeSmall
        font.bold: true
        color: Tokens.textColor
    }
}
