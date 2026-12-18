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
    property color surfaceColor: Theme.surface
    property color accentBorderColor: "transparent"

    padding: cardPadding

    onAlertActiveChanged: {
        if (!alertActive) {
            cardBackground.color = root.surfaceColor
        }
    }

    onSurfaceColorChanged: {
        if (!alertActive) {
            cardBackground.color = root.surfaceColor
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
            color: root.surfaceColor
            border.width: root.alertActive ? 2 : (!Qt.colorEqual(root.accentBorderColor, "transparent") ? Theme.borderWidth : 0)
            border.color: root.alertActive ? Theme.error : root.accentBorderColor

            SequentialAnimation {
                running: root.alertActive
                loops: Animation.Infinite

                ColorAnimation {
                    target: cardBackground
                    property: "color"
                    to: Qt.tint(root.surfaceColor, Qt.rgba(Theme.error.r, Theme.error.g, Theme.error.b, 0.35))
                    duration: 900
                    easing.type: Easing.InOutSine
                }

                ColorAnimation {
                    target: cardBackground
                    property: "color"
                    to: root.surfaceColor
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
