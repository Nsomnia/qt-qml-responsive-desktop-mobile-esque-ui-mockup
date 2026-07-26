pragma Singleton
import QtQuick

QtObject {
    // Catppuccin Mocha Palette
    readonly property color rosewater: "#f5e0dc"
    readonly property color flamingo: "#f2cdcd"
    readonly property color pink: "#f5c2e7"
    readonly property color mauve: "#cba6f7"
    readonly property color red: "#f38ba8"
    readonly property color maroon: "#eba0ac"
    readonly property color peach: "#fab387"
    readonly property color yellow: "#f9e2af"
    readonly property color green: "#a6e3a1"
    readonly property color teal: "#94e2d5"
    readonly property color sky: "#89dceb"
    readonly property color sapphire: "#74c7ec"
    readonly property color blue: "#89b4fa"
    readonly property color lavender: "#b4befe"
    
    readonly property color text: "#cdd6f4"
    readonly property color subtext1: "#bac2de"
    readonly property color subtext0: "#a6adc8"
    readonly property color overlay2: "#9399b2"
    readonly property color overlay1: "#7f849c"
    readonly property color overlay0: "#6c7086"
    
    readonly property color surface2: "#585b70"
    readonly property color surface1: "#45475a"
    readonly property color surface0: "#313244"
    
    readonly property color base: "#1e1e2e"
    readonly property color mantle: "#181825"
    readonly property color crust: "#11111b"
    
    // Semantic Colors
    readonly property color accent: mauve
    readonly property color accentHover: Qt.lighter(mauve, 1.15)
    readonly property color secondaryAccent: teal
    readonly property color highlight: blue
    readonly property color warning: yellow
    readonly property color error: red
    readonly property color success: green

    // Radii
    readonly property int radiusS: 6
    readonly property int radiusM: 12
    readonly property int radiusL: 18
    readonly property int radiusXL: 24
    readonly property int radiusPill: 999

    // Spacing
    readonly property int spaceXS: 4
    readonly property int spaceS: 8
    readonly property int spaceM: 16
    readonly property int spaceL: 24
    readonly property int spaceXL: 32

    // Typography
    readonly property string fontFamily: "SF Pro Display, -apple-system, system-ui, Segoe UI, Roboto, sans-serif"
    readonly property string fontMono: "SF Mono, JetBrains Mono, Menlo, monospace"
    readonly property int fontSizeCaption: 11
    readonly property int fontSizeBodySmall: 13
    readonly property int fontSizeBody: 14
    readonly property int fontSizeHeading3: 16
    readonly property int fontSizeHeading2: 20
    readonly property int fontSizeHeading1: 26
    readonly property int fontSizeDisplay: 34

    // Breakpoints for Responsive Layout
    readonly property int mobileBreakpoint: 768
    readonly property int tabletBreakpoint: 1024
}
