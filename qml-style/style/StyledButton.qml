import QtQuick
import QtQuick.Controls
import "."

Button {
    id: control
    property bool destructive: false
    property bool flatStyle: false

    spacing: Theme.spacing
    padding: Theme.padding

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
    }

    background: Rectangle {
        implicitWidth: Theme.buttonMinWidth
        implicitHeight: Theme.controlHeight
        radius: Theme.radius
        color: control.flatStyle
               ? (control.down ? Theme.trackMuted : (control.hovered ? Theme.background : "transparent"))
               : (control.down ? (control.destructive ? Theme.error : Theme.mainColor) : Theme.surface)
        border.color: control.flatStyle ? "transparent" : Theme.border
        border.width: control.flatStyle ? 0 : Theme.borderWidth
    }
}
