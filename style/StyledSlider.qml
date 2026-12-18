import QtQuick
import QtQuick.Controls
import "."

Slider {
    id: control
    opacity: control.enabled ? 1.0 : 0.4

    HoverHandler {
        cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
    }

    background: Rectangle {
        x: control.leftPadding
        y: control.topPadding + control.availableHeight / 2 - height / 2
        implicitWidth: Theme.sliderMinWidth
        implicitHeight: Theme.sliderTrackHeight
        width: control.availableWidth
        height: implicitHeight
        radius: Theme.tinyRadius
        color: Theme.trackMuted

        Rectangle {
            width: control.visualPosition * parent.width
            height: parent.height
            color: control.pressed ? Theme.okDark : Theme.ok
            radius: Theme.tinyRadius

            Behavior on color {
                ColorAnimation { duration: Theme.animFast }
            }
        }
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: control.topPadding + control.availableHeight / 2 - height / 2
        implicitWidth: Theme.sliderHandleSize
        implicitHeight: Theme.sliderHandleSize
        radius: Theme.sliderHandleSize / 2
        color: control.pressed
               ? Theme.handlePressed
               : (control.hovered && control.enabled ? Theme.surfaceHover : Theme.handleSurface)
        border.color: control.visualFocus
                      ? Theme.mainColor
                      : (control.hovered || control.pressed ? Theme.borderHover : Theme.trackMuted)
        scale: (control.pressed || (control.hovered && control.enabled)) ? 1.08 : 1.0

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on scale {
            NumberAnimation {
                duration: Theme.animFast
                easing.type: Easing.OutCubic
            }
        }
    }
}
