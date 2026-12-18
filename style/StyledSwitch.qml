import QtQuick
import QtQuick.Controls
import "."

Switch {
    id: control

    indicator: Rectangle {
        implicitWidth: Theme.switchWidth
        implicitHeight: Theme.switchHeight
        x: control.leftPadding
        y: parent.height / 2 - height / 2
        radius: Theme.switchHeight / 2
        color: control.checked ? Theme.okDark : Theme.surface
        border.color: control.checked ? Theme.okDark : Theme.border

        Rectangle {
            x: control.checked ? parent.width - width : 0
            width: Theme.switchHeight
            height: Theme.switchHeight
            radius: Theme.switchHeight / 2
            color: control.down ? Theme.border : Theme.surface
            border.color: control.checked ? (control.down ? Theme.okDark : Theme.ok) : Theme.danger
        }
    }

    contentItem: Text {
        text: control.text
        font: control.font
        opacity: enabled ? 1.0 : 0.3
        color: control.down ? Theme.okDark : Theme.ok
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        leftPadding: control.indicator.width + control.spacing
    }
}
