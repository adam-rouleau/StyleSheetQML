import QtQuick
import QtQuick.Controls
import "."

ToolButton {
    id: control
    spacing: Theme.spacing
    padding: Theme.padding

    contentItem: SubtitleText {
        text: control.text
        color: (control.checked || control.down) ? Theme.textOnAccent : Theme.textPrimary
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        radius: Theme.radius
        color: (control.checked || control.down) ? Theme.mainColor : Theme.surface
    }
}
