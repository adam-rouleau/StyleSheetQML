set_source_files_properties(Theme.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt_add_library(qml_style STATIC)
set_target_properties(qml_style PROPERTIES AUTOMOC ON)

qt_add_qml_module(qml_style
    URI style
    VERSION 1.0
    RESOURCE_PREFIX /qt/qml
    QML_FILES
        Theme.qml
        Card.qml
        CardHeader.qml
        MetricLabel.qml
        MetricValue.qml
        PageContainer.qml
        SpacedCol.qml
        SpacedRow.qml
        SpacedTabButton.qml
        SpacedToolBar.qml
        SpacedToolButton.qml
        StatusCheckBox.qml
        StyledButton.qml
        StyledGroupBox.qml
        StyledPopup.qml
        StyledProgressBar.qml
        StyledScrollBar.qml
        StyledSlider.qml
        StyledSpinBox.qml
        StyledSwitch.qml
        StyledTabBar.qml
        SubtitleText.qml
)

target_link_libraries(qml_style PUBLIC
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::QuickEffects
    Qt6::Qml
)
