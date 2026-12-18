import QtQuick
import QtQuick.Controls
import "."

CheckBox {
    id: control
    property bool active: false
    property bool okState: false

    checkable: false
    focusPolicy: Qt.NoFocus
    hoverEnabled: false
    leftPadding: 0

    background: Item {}

    indicator: Rectangle {
        implicitWidth: Theme.checkBoxSize
        implicitHeight: Theme.checkBoxSize
        x: control.leftPadding
        y: control.height / 2 - height / 2
        radius: Theme.smallRadius
        color: Theme.surface
        border.color: control.active ? Theme.textPrimary : Theme.textMuted

        Rectangle {
            width: Theme.checkBoxMarkSize
            height: Theme.checkBoxMarkSize
            x: (Theme.checkBoxSize - Theme.checkBoxMarkSize) / 2
            y: (Theme.checkBoxSize - Theme.checkBoxMarkSize) / 2
            radius: Theme.tinyRadius
            color: control.okState ? Theme.ok : Theme.danger
            visible: control.active
        }
    }

    contentItem: Text {
        text: control.text
        font: control.font
        opacity: enabled ? 1.0 : 0.3
        color: control.active ? Theme.textPrimary : Theme.textMuted
        verticalAlignment: Text.AlignVCenter
        leftPadding: control.indicator.width + control.spacing
    }
}
