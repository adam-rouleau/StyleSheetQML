cmake_minimum_required(VERSION 3.24)

project(QmlStyle VERSION 1.0.0 LANGUAGES CXX)

find_package(Qt6 6.9 REQUIRED COMPONENTS Quick QuickControls2 QuickEffects Qml)

add_subdirectory(style)
