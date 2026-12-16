pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import ".."

// Bottom left: the session pill, opening the list of sessions above it, and
// the keyboard layout pill (only with more than one layout), which cycles.
// The list's state lives in Greeter, so Main's keys drive it in any layout
RowLayout {
    id: root

    // The list opens below the pill instead of above (near a top edge)
    property bool opensDown: false
    // Room for both pills; the session name elides past it
    property real maxWidth: Number.POSITIVE_INFINITY

    spacing: Tokens.spacing

    Pill {
        id: sessionPill

        // The layout pill keeps its size; this one elides
        maxWidth: root.maxWidth - (layoutPill.visible ? layoutPill.implicitWidth + root.spacing : 0)

        icon: "\u{f0379}"
        text: (Greeter.session?.name ?? "") + "  " + (Greeter.sessionsOpen ? "\u{f0143}" : "\u{f0140}")
        accent: Tokens.accentColor
        active: Greeter.sessionsOpen
        onClicked: {
            Greeter.toggleSessions();
            Greeter.focusRequested();
        }

        // Sessions, growing up (or down) from the pill. A Popup (the
        // window's overlay), not a child drawn outside the pill: Qt 6.11
        // skips pointer delivery to children outside their parent's bounds
        // when it misjudges them (QTBUG-140340's optimization), so clicks
        // on the rows fell through
        Popup {
            id: list

            x: 0
            y: root.opensDown ? sessionPill.height + Tokens.spacing : -height - Tokens.spacing
            width: Math.max(sessionPill.width, column.implicitWidth + Tokens.padding * 2)
            padding: Tokens.padding
            // Keys stay with Main's hidden input; Main closes the list
            focus: false
            closePolicy: Popup.NoAutoClose
            visible: Greeter.sessionsOpen
            transformOrigin: root.opensDown ? Popup.TopLeft : Popup.BottomLeft

            enter: Transition {
                NumberAnimation {
                    property: "opacity"
                    from: 0
                    to: 1
                    duration: Tokens.animDuration
                    easing.type: Easing.OutCubic
                }
                NumberAnimation {
                    property: "scale"
                    from: Tokens.animPopupFromScale
                    to: 1
                    duration: Tokens.animDurationLong
                    easing.type: Tokens.animPopupEasing
                }
            }

            exit: Transition {
                NumberAnimation {
                    property: "opacity"
                    to: 0
                    duration: Tokens.animDuration
                    easing.type: Easing.OutCubic
                }
                NumberAnimation {
                    property: "scale"
                    to: Tokens.animPopupFromScale
                    duration: Tokens.animDurationLong
                    easing.type: Tokens.animPopupEasing
                }
            }

            background: Rectangle {
                radius: Tokens.radiusLarge
                color: Tokens.cardColor
                border.width: 1
                border.color: Tokens.cardBorderColor
            }

            contentItem: ColumnLayout {
                id: column

                spacing: 0

                Repeater {
                    model: Greeter.sessions

                    Rectangle {
                        id: entry

                        required property var modelData
                        required property int index
                        readonly property bool current: index === Greeter.sessionIndex

                        Layout.fillWidth: true
                        implicitWidth: entryRow.implicitWidth + Tokens.padding * 4
                        implicitHeight: Tokens.pillHeight
                        radius: Tokens.radius
                        color: entryMouse.containsMouse || index === Greeter.sessionHighlighted ? Tokens.cardHoverColor : Qt.alpha(Tokens.cardHoverColor, 0)

                        Behavior on color {
                            ColorAnimation {
                                duration: Tokens.animDurationShort
                            }
                        }

                        RowLayout {
                            id: entryRow

                            anchors.fill: parent
                            anchors.leftMargin: Tokens.padding * 2
                            anchors.rightMargin: Tokens.padding * 2
                            spacing: Tokens.spacing

                            Text {
                                Layout.fillWidth: true
                                text: entry.modelData.name
                                font.family: Tokens.font
                                font.pixelSize: Tokens.fontSizeNormal
                                font.bold: entry.current
                                color: entry.current ? Tokens.textColor : Tokens.subtextColor
                            }

                            Text {
                                visible: entry.current
                                text: "\u{f012c}"
                                font.family: Tokens.font
                                font.pixelSize: Tokens.fontSizeIconSmall
                                color: Tokens.accentColor
                            }
                        }

                        MouseArea {
                            id: entryMouse

                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onEntered: Greeter.sessionHighlighted = entry.index
                            onClicked: {
                                Greeter.sessionHighlighted = entry.index;
                                Greeter.pickSession();
                                Greeter.focusRequested();
                            }
                        }
                    }
                }
            }
        }
    }

    Pill {
        id: layoutPill

        readonly property var layouts: keyboard.layouts ?? []
        readonly property int current: keyboard.currentLayout

        visible: layouts.length > 1
        icon: "\u{f030c}"
        text: layouts[current]?.shortName ?? ""
        onClicked: {
            keyboard.currentLayout = (current + 1) % layouts.length;
            Greeter.focusRequested();
        }
    }
}
