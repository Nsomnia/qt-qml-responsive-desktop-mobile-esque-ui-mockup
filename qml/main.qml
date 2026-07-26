import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import Components 1.0
import Views 1.0

ApplicationWindow {
    id: window
    width: 1200
    height: 800
    minimumWidth: 400
    minimumHeight: 600
    visible: true
    title: "Suno AI Music Suite — Responsive QML Desktop/Mobile Frontend"
    color: Theme.base

    property bool isMobileMode: width < Theme.mobileBreakpoint
    property int currentNavIndex: 0

    // Desktop/Mobile Responsive Shell Container
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Header Bar
        HeaderBar {
            id: header
            Layout.fillWidth: true
            isMobile: window.isMobileMode
            viewTitle: {
                switch(window.currentNavIndex) {
                    case 0: return "✨ Suno AI Music Studio"
                    case 1: return "🎬 projectM & FFmpeg Video Synthesizer"
                    case 2: return "📝 LLM Lyrics Assistant & Editor"
                    case 3: return "🎵 Media Library & Asset Manager"
                    case 4: return "⚙️ Settings & Engine Controls"
                    default: return "Suno AI Studio"
                }
            }
            onToggleMobilePreview: {
                if (window.width > 800) {
                    window.width = 450
                } else {
                    window.width = 1200
                }
            }
        }

        // Main Center Area (Sidebar + Content Stack)
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // Desktop Sidebar Navigation
            SidebarNav {
                id: sidebar
                visible: !window.isMobileMode
                Layout.fillHeight: true
                currentIndex: window.currentNavIndex
                onNavSelected: function(idx) { window.currentNavIndex = idx }
            }

            // Central View Stack
            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: Theme.base
                clip: true

                StackLayout {
                    anchors.fill: parent
                    anchors.margins: window.isMobileMode ? Theme.spaceS : Theme.spaceL
                    currentIndex: window.currentNavIndex

                    SunoStudioView {
                        onPlayTrack: function(title, style) {
                            transport.currentTitle = title
                            transport.currentStyle = style + " • Suno v3.5"
                            transport.isPlaying = true
                        }
                        onSendToProjectM: function(title) {
                            transport.currentTitle = title
                            window.currentNavIndex = 1
                        }
                        onSendToLyrics: function(prompt) {
                            window.currentNavIndex = 2
                        }
                    }

                    ProjectMVideoView {
                        id: projectmView
                    }

                    LlmLyricsView {
                        id: lyricsView
                    }

                    MediaLibraryView {
                        id: mediaView
                    }

                    SettingsView {
                        id: settingsView
                    }
                }
            }
        }

        // Bottom Navigation Bar for Mobile
        MobileNavBar {
            visible: window.isMobileMode
            Layout.fillWidth: true
            currentIndex: window.currentNavIndex
            onNavSelected: function(idx) { window.currentNavIndex = idx }
        }

        // Persistent Media Player Transport Bar
        TransportBar {
            id: transport
            Layout.fillWidth: true
            isPlaying: false
            onPlayPauseClicked: transport.isPlaying = !transport.isPlaying
            onOpenVisualizerClicked: window.currentNavIndex = 1
            onOpenLyricsClicked: window.currentNavIndex = 2
        }
    }
}
