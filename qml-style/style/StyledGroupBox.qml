import QtQuick
import QtQuick.Controls
import "."

GroupBox {
    id: control
    padding: Theme.padding
    topPadding: Theme.padding + 16

    background: Rectangle {
        y: (control.label ? control.label.implicitHeight : Theme.headerSize) + Theme.spacingSmall
        width: parent.width
        height: parent.height - y
        color: "transparent"
        border.color: Theme.border
        radius: Theme.radius
    }

    label: MetricLabel {
        x: control.leftPadding
        width: control.availableWidth
        text: control.title
        horizontalAlignment: Text.AlignLeft
        elide: Text.ElideRight
    }
}
