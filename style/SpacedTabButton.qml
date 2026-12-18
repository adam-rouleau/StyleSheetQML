import QtQuick
import QtQuick.Controls
import "."

TabButton {
    id: control
    property bool alertActive: false
    property color accentColor: Theme.mainColor
    property color inactiveColor: Theme.surface
    spacing: Theme.spacing
    padding: Theme.paddingSmall
    implicitWidth: Math.max(Theme.tabMinWidth, contentItem.implicitWidth + leftPadding + rightPadding)
    opacity: control.enabled ? 1.0 : 0.4

    HoverHandler {
        cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    onAlertActiveChanged: {
        if (!alertActive) {
            alertDot.opacity = 1.0
        }
    }

    contentItem: Text {
        text: control.text
        color: control.checked ? Theme.textOnAccent : Theme.textPrimary
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }
    }

    background: Rectangle {
        radius: Theme.radius
        color: control.checked
               ? control.accentColor
               : (control.hovered && control.enabled ? Qt.lighter(control.inactiveColor, 1.35) : control.inactiveColor)
        border.color: control.visualFocus ? Theme.mainColor : "transparent"
        border.width: control.visualFocus ? Theme.borderWidth : 0

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }

        Rectangle {
            id: alertDot
            width: 8
            height: 8
            radius: 4
            color: Theme.error
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: 4
            visible: control.alertActive

            SequentialAnimation on opacity {
                running: control.alertActive
                loops: Animation.Infinite

                NumberAnimation {
                    from: 1.0
                    to: 0.2
                    duration: 900
                    easing.type: Easing.InOutSine
                }

                NumberAnimation {
                    from: 0.2
                    to: 1.0
                    duration: 900
                    easing.type: Easing.InOutSine
                }
            }
        }
    }
}
