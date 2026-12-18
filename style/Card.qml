import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts
import "."

Pane {
    id: root
    default property alias content: layout.data
    property int cardPadding: Theme.padding
    property bool alertActive: false

    padding: cardPadding

    onAlertActiveChanged: {
        if (!alertActive) {
            cardBackground.color = Theme.surface
        }
    }

    background: Item {
        RectangularShadow {
            anchors.fill: cardBackground
            offset.x: Theme.shadowOffset
            offset.y: Theme.shadowOffset
            radius: cardBackground.radius
            blur: Theme.shadowBlur
            spread: 0
            color: Theme.shadow
        }

        Rectangle {
            id: cardBackground
            anchors.fill: parent
            radius: Theme.radius
            color: Theme.surface
            border.width: root.alertActive ? 2 : 0
            border.color: Theme.error

            SequentialAnimation {
                running: root.alertActive
                loops: Animation.Infinite

                ColorAnimation {
                    target: cardBackground
                    property: "color"
                    to: Qt.tint(Theme.surface, Qt.rgba(Theme.error.r, Theme.error.g, Theme.error.b, 0.35))
                    duration: 900
                    easing.type: Easing.InOutSine
                }

                ColorAnimation {
                    target: cardBackground
                    property: "color"
                    to: Theme.surface
                    duration: 900
                    easing.type: Easing.InOutSine
                }
            }
        }
    }

    contentItem: ColumnLayout {
        id: layout
        spacing: Theme.spacing
    }
}
