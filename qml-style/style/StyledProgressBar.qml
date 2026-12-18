import QtQuick
import QtQuick.Controls
import "."

ProgressBar {
    id: control

    onIndeterminateChanged: if (!indeterminate) bar.x = 0

    background: Rectangle {
        implicitWidth: Theme.progressBarMinWidth
        implicitHeight: Theme.progressBarHeight
        color: Theme.trackMuted
        radius: Theme.smallRadius
    }

    contentItem: Item {
        implicitWidth: Theme.progressBarMinWidth
        implicitHeight: Theme.progressBarHeight
        clip: true

        Rectangle {
            id: bar
            width: control.indeterminate ? parent.width * 0.35 : control.visualPosition * parent.width
            height: parent.height
            radius: Theme.smallRadius
            color: Theme.mainColor
            x: 0

            SequentialAnimation on x {
                running: control.indeterminate && control.visible
                loops: Animation.Infinite
                onRunningChanged: if (!running) bar.x = 0
                NumberAnimation { from: 0; to: control.availableWidth * 0.65; duration: 700 }
                NumberAnimation { from: control.availableWidth * 0.65; to: 0; duration: 700 }
            }
        }
    }

    Behavior on value {
        NumberAnimation {
            duration: 250
        }
    }
}
