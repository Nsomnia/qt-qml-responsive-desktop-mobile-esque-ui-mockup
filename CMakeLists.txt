cmake_minimum_required(VERSION 3.16)
project(SunoStudioSuite LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Controls2 Layouts)

qt_standard_project_setup()

qt_add_executable(SunoStudioSuite
    main.cpp
)

qt_add_qml_module(SunoStudioSuite
    URI SunoStudioSuite
    VERSION 1.0
    QML_FILES
        qml/main.qml
        qml/Theme/Theme.qml
        qml/Components/Card.qml
        qml/Components/IconButton.qml
        qml/Components/PrimaryButton.qml
        qml/Components/TagChip.qml
        qml/Components/WaveformVisualizer.qml
        qml/Components/TransportBar.qml
        qml/Components/SidebarNav.qml
        qml/Components/MobileNavBar.qml
        qml/Components/HeaderBar.qml
        qml/Views/SunoStudioView.qml
        qml/Views/ProjectMVideoView.qml
        qml/Views/LlmLyricsView.qml
        qml/Views/MediaLibraryView.qml
        qml/Views/SettingsView.qml
)

target_link_libraries(SunoStudioSuite PRIVATE
    Qt6::Quick
    Qt6::Controls2
    Qt6::Layouts
)
