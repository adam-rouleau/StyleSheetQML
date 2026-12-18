import QtQuick
import QtQuick.Controls
import "."

ScrollBar {
    id: control
    policy: ScrollBar.AsNeeded
    hoverEnabled: true

    HoverHandler {
        cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    contentItem: Rectangle {
        implicitWidth: Theme.scrollBarSize
        implicitHeight: Theme.scrollBarSize
        radius: Theme.smallRadius
        color: control.pressed
               ? Theme.mainColor
               : (control.hovered ? Theme.borderHover : Theme.trackMuted)
        opacity: (control.active || control.hovered || control.pressed) ? 1.0 : 0.45

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on opacity {
            NumberAnimation {
                duration: Theme.animNormal
                easing.type: Easing.OutCubic
            }
        }
    }
}
