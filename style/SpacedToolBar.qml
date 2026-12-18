import QtQuick
import QtQuick.Controls
import "."

ToolBar {
    anchors {
        top: parent.top
        left: parent.left
        right: parent.right
    }
    padding: Theme.padding

    background: Rectangle {
        color: Theme.surface
    }
}
