import QtQuick
import QtQuick.Controls
import "."

TabButton {
    id: control
    property bool alertActive: false
    spacing: Theme.spacing
    padding: Theme.paddingSmall
    implicitWidth: Math.max(Theme.tabMinWidth, contentItem.implicitWidth + leftPadding + rightPadding)

    onAlertActiveChanged: {
        if (!alertActive) {
            alertDot.opacity = 1.0
        }
    }

    contentItem: Text {
        text: control.text
        color: control.checked ? Theme.textOnAccent : Theme.textPrimary
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        radius: Theme.radius
        color: control.checked ? Theme.mainColor : Theme.surface

        Rectangle {
            id: alertDot
            width: 8
            height: 8
            radius: 4
            color: Theme.error
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: 4
            visible: control.alertActive

            SequentialAnimation on opacity {
                running: control.alertActive
                loops: Animation.Infinite

                NumberAnimation {
                    from: 1.0
                    to: 0.2
                    duration: 900
                    easing.type: Easing.InOutSine
                }

                NumberAnimation {
                    from: 0.2
                    to: 1.0
                    duration: 900
                    easing.type: Easing.InOutSine
                }
            }
        }
    }
}
