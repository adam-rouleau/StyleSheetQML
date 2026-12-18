import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import "."

Popup {
    dim: true
    padding: Theme.padding

    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; duration: Theme.animNormal; easing.type: Easing.OutCubic }
        NumberAnimation { property: "scale"; from: 0.94; to: 1.0; duration: Theme.animNormal; easing.type: Easing.OutCubic }
    }

    exit: Transition {
        NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; duration: Theme.animFast; easing.type: Easing.InCubic }
        NumberAnimation { property: "scale"; from: 1.0; to: 0.94; duration: Theme.animFast; easing.type: Easing.InCubic }
    }

    background: Item {
        RectangularShadow {
            anchors.fill: popupBackground
            offset.x: Theme.shadowOffset
            offset.y: Theme.shadowOffset
            radius: popupBackground.radius
            blur: Theme.shadowBlur
            spread: 0
            color: Theme.shadow
        }

        Rectangle {
            id: popupBackground
            anchors.fill: parent
            radius: Theme.radius
            color: Theme.surface
            border.color: Theme.border
        }
    }
}
