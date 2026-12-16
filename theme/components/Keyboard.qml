import QtQuick
import QtQuick.VirtualKeyboard
import ".."

// On-screen keyboard at the bottom of the screen, for a broken key or a
// layout that doesn't match the keys. Shown with Greeter.keyboardOpen (the
// keyboard button, F3). Its keys reach the hidden input like real ones, so
// Enter logs in. Needs SDDM's InputMethod=qtvirtualkeyboard; this panel then
// replaces Qt's own full-screen keyboard window
// (QT_VIRTUALKEYBOARD_DESKTOP_DISABLE=1 in GreeterEnvironment, see README).
// The root fills the screen (the Loader sizes it) and takes no input itself
Item {
    readonly property alias active: panel.active

    InputPanel {
        id: panel

        width: Math.min(parent.width, Tokens.keyboardWidth)
        anchors.horizontalCenter: parent.horizontalCenter
        y: Greeter.keyboardOpen ? parent.height - height : parent.height
        visible: y < parent.height

        Behavior on y {
            NumberAnimation {
                duration: Tokens.animDurationLong
                easing.type: Easing.OutCubic
            }
        }
    }
}
