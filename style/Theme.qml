pragma Singleton
import QtQuick

QtObject {
    readonly property color mainColor: "#ddff00"
    readonly property color background: "#0e100d"
    readonly property color surface: "#171a15"
    readonly property color surfaceHover: "#1f241c"
    readonly property color textPrimary: "#f1f4ec"
    readonly property color textMuted: "#9da695"
    readonly property color textOnAccent: "#11140d"
    readonly property color border: "#31372c"
    readonly property color borderHover: "#454e3e"
    readonly property color shadow: "#80000000"
    readonly property color ok: "#4ade80"
    readonly property color okDark: "#22c55e"
    readonly property color error: "#f85149"
    readonly property color danger: "#f85149"
    readonly property color dangerSubtle: "#2d1615"
    readonly property color accentSubtle: "#252a16"
    readonly property color trackMuted: "#31372c"
    readonly property color handleSurface: "#21251e"
    readonly property color handlePressed: "#2a3026"
    readonly property color tableHeader: "#21251e"
    readonly property color tableRow: "#131611"
    readonly property color info: "#38bdf8"
    readonly property color infoSurface: "#141e24"
    readonly property color infoBackground: "#0d1419"
    readonly property color infoBorder: "#264659"

    readonly property int spacing: 12
    readonly property int spacingSmall: 5
    readonly property int radius: 12
    readonly property int padding: 12
    readonly property int paddingSmall: 8
    readonly property int innerMargin: 10
    readonly property int smallRadius: 4
    readonly property int tinyRadius: 2
    readonly property int borderWidth: 1

    readonly property int tabMinWidth: 32
    readonly property int buttonMinWidth: 96
    readonly property int controlHeight: 40
    readonly property int spinBoxWidth: 104
    readonly property int spinBoxHeight: 36
    readonly property int spinBoxButtonWidth: 26
    readonly property int switchWidth: 58
    readonly property int switchHeight: 32
    readonly property int sliderMinWidth: 120
    readonly property int sliderTrackHeight: 7
    readonly property int sliderHandleSize: 32
    readonly property int progressBarMinWidth: 192
    readonly property int progressBarHeight: 8
    readonly property int checkBoxSize: 30
    readonly property int checkBoxMarkSize: 16
    readonly property int scrollBarSize: 8
    readonly property int iconSize: 40
    readonly property int shadowOffset: 2
    readonly property int shadowBlur: 10
    readonly property int animFast: 120
    readonly property int animNormal: 200

    readonly property int titleSize: 20
    readonly property int headerSize: 17
    readonly property int valueSize: 15
    readonly property int subheaderSize: 12
    readonly property int labelSize: 10
}
