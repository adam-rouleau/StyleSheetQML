import QtQuick
import QtQuick.Controls
import "."

Switch {
    id: control
    opacity: control.enabled ? 1.0 : 0.4

    HoverHandler {
        cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    indicator: Rectangle {
        implicitWidth: Theme.switchWidth
        implicitHeight: Theme.switchHeight
        x: control.leftPadding
        y: parent.height / 2 - height / 2
        radius: Theme.switchHeight / 2
        color: control.checked ? Theme.okDark : (control.hovered && control.enabled ? Theme.surfaceHover : Theme.surface)
        border.color: control.visualFocus
                      ? Theme.mainColor
                      : (control.checked ? Theme.okDark : (control.hovered && control.enabled ? Theme.borderHover : Theme.border))

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }

        Rectangle {
            x: control.checked ? parent.width - width : 0
            width: Theme.switchHeight
            height: Theme.switchHeight
            radius: Theme.switchHeight / 2
            color: control.down ? Theme.border : (control.hovered && control.enabled ? Theme.surfaceHover : Theme.surface)
            border.color: control.checked ? (control.down ? Theme.okDark : Theme.ok) : Theme.danger

            Behavior on x {
                NumberAnimation {
                    duration: Theme.animFast
                    easing.type: Easing.OutCubic
                }
            }

            Behavior on color {
                ColorAnimation { duration: Theme.animFast }
            }

            Behavior on border.color {
                ColorAnimation { duration: Theme.animFast }
            }
        }
    }

    contentItem: Text {
        text: control.text
        font: control.font
        color: control.down ? Theme.okDark : Theme.ok
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        leftPadding: control.indicator.width + control.spacing

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }
    }
}
