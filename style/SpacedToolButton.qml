import QtQuick
import QtQuick.Controls
import "."

ToolButton {
    id: control
    spacing: Theme.spacing
    padding: Theme.padding
    opacity: control.enabled ? 1.0 : 0.4

    HoverHandler {
        cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    contentItem: SubtitleText {
        text: control.text
        color: (control.checked || control.down) ? Theme.textOnAccent : Theme.textPrimary
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }
    }

    background: Rectangle {
        radius: Theme.radius
        color: (control.checked || control.down)
               ? Theme.mainColor
               : (control.hovered && control.enabled ? Theme.surfaceHover : Theme.surface)
        border.color: control.visualFocus
                      ? Theme.mainColor
                      : (control.hovered && control.enabled ? Theme.borderHover : Theme.border)
        border.width: Theme.borderWidth

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }
    }
}
