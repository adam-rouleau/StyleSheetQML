import QtQuick
import QtQuick.Layouts
import "."

RowLayout {
    id: root
    property string title: ""
    property string subtitle: ""
    property url iconSource: ""

    Layout.fillWidth: true
    spacing: Theme.spacing

    Image {
        visible: root.iconSource.toString() !== ""
        source: root.iconSource
        Layout.preferredWidth: Theme.iconSize
        Layout.preferredHeight: Theme.iconSize
        sourceSize.width: Theme.iconSize
        sourceSize.height: Theme.iconSize
        fillMode: Image.PreserveAspectFit
    }

    ColumnLayout {
        Layout.fillWidth: true
        spacing: 0

        Text {
            Layout.fillWidth: true
            text: root.title
            font.pointSize: Theme.headerSize
            font.bold: true
            color: Theme.textPrimary
            elide: Text.ElideRight
        }

        Text {
            Layout.fillWidth: true
            visible: root.subtitle !== ""
            text: root.subtitle
            font.pointSize: Theme.subheaderSize
            color: Theme.textMuted
            elide: Text.ElideRight
        }
    }
}
