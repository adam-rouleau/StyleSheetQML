import QtQuick
import QtQuick.Controls
import "."

Page {
    id: root
    property color backgroundColor: Theme.background
    padding: Theme.padding

    background: Rectangle {
        color: root.backgroundColor
    }
}
