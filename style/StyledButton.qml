import QtQuick
import QtQuick.Controls
import "."

Button {
    id: control
    property bool destructive: false
    property bool flatStyle: false

    spacing: Theme.spacing
    padding: Theme.padding
    opacity: control.enabled ? 1.0 : 0.4

    HoverHandler {
        cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    contentItem: Text {
        text: control.text
        font: control.font
        color: !control.enabled
               ? Theme.textMuted
               : (control.down && !control.flatStyle
                  ? Theme.textOnAccent
                  : (control.destructive ? Theme.error : Theme.textPrimary))
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }
    }

    background: Rectangle {
        implicitWidth: Theme.buttonMinWidth
        implicitHeight: Theme.controlHeight
        radius: Theme.radius
        color: {
            if (control.flatStyle) {
                if (control.down) return control.destructive ? Theme.dangerSubtle : Theme.trackMuted
                if (control.hovered) return control.destructive ? Theme.dangerSubtle : Theme.surfaceHover
                return "transparent"
            }
            if (control.down) return control.destructive ? Theme.error : Theme.mainColor
            if (control.hovered && control.enabled) return control.destructive ? Theme.dangerSubtle : Theme.surfaceHover
            return Theme.surface
        }
        border.color: {
            if (control.visualFocus) return Theme.mainColor
            if (control.flatStyle) return (control.hovered && control.destructive && control.enabled) ? Theme.error : "transparent"
            if (control.hovered && control.enabled) return control.destructive ? Theme.error : Theme.borderHover
            return Theme.border
        }
        border.width: (control.flatStyle && !control.visualFocus && !(control.hovered && control.destructive && control.enabled)) ? 0 : Theme.borderWidth

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }
    }
}
