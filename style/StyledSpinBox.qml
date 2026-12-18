import QtQuick
import QtQuick.Controls
import "."

SpinBox {
    id: control
    property string suffix: ""

    implicitWidth: Theme.spinBoxWidth
    implicitHeight: Theme.spinBoxHeight
    leftPadding: Theme.spinBoxButtonWidth
    rightPadding: Theme.spinBoxButtonWidth
    topPadding: 0
    bottomPadding: 0
    font.pointSize: Theme.labelSize
    editable: true
    wheelEnabled: true
    opacity: control.enabled ? 1.0 : 0.4

    textFromValue: function(value, locale) {
        return qsTr("%1" + suffix).arg(value)
    }

    valueFromText: function(text, locale) {
        var stripped = suffix !== "" ? text.replace(suffix, "") : text
        var parsed = parseInt(stripped.trim(), 10)
        return isNaN(parsed) ? control.value : parsed
    }

    contentItem: TextInput {
        text: control.textFromValue(control.value, control.locale)
        font: control.font
        color: Theme.textPrimary
        selectionColor: Theme.mainColor
        selectedTextColor: Theme.textOnAccent
        selectByMouse: true
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        readOnly: !control.editable
        validator: control.validator
        inputMethodHints: Qt.ImhFormattedNumbersOnly
    }

    up.indicator: Rectangle {
        x: control.mirrored ? 0 : parent.width - width
        height: parent.height
        implicitWidth: Theme.spinBoxButtonWidth
        implicitHeight: Theme.spinBoxHeight
        color: control.up.pressed
               ? Theme.trackMuted
               : (control.up.hovered && control.enabled ? Theme.surfaceHover : Theme.surface)
        border.color: control.up.hovered && control.enabled ? Theme.borderHover : Theme.border
        radius: Theme.smallRadius

        HoverHandler {
            cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
        }

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }

        Text {
            text: "+"
            font: control.font
            color: Theme.textPrimary
            anchors.centerIn: parent
        }
    }

    down.indicator: Rectangle {
        x: control.mirrored ? parent.width - width : 0
        height: parent.height
        implicitWidth: Theme.spinBoxButtonWidth
        implicitHeight: Theme.spinBoxHeight
        color: control.down.pressed
               ? Theme.trackMuted
               : (control.down.hovered && control.enabled ? Theme.surfaceHover : Theme.surface)
        border.color: control.down.hovered && control.enabled ? Theme.borderHover : Theme.border
        radius: Theme.smallRadius

        HoverHandler {
            cursorShape: control.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
        }

        Behavior on color {
            ColorAnimation { duration: Theme.animFast }
        }

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }

        Text {
            text: "-"
            font: control.font
            color: Theme.textPrimary
            anchors.centerIn: parent
        }
    }

    background: Rectangle {
        implicitWidth: Theme.spinBoxWidth
        implicitHeight: Theme.spinBoxHeight
        color: Theme.surface
        border.color: control.activeFocus
                      ? Theme.mainColor
                      : (control.hovered && control.enabled ? Theme.borderHover : Theme.border)
        radius: Theme.smallRadius

        Behavior on border.color {
            ColorAnimation { duration: Theme.animFast }
        }
    }
}
