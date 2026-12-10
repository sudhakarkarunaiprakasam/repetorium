pragma Singleton

import QtQuick
import "BrandColors.js" as BrandColors

// Reactive theme bus and shared visual tokens. See docs/DESIGN_LANGUAGE.md.
QtObject {
    id: theme

    // Theme ID, driven by Main.qml and read-only for everything else.
    property string mode: BrandColors.defaultTheme
    readonly property bool isDark: BrandColors.isDarkTheme(mode)
    readonly property var palette: BrandColors.forTheme(mode)

    // Restrained rounding shared with Scriptorium's desktop controls.
    readonly property int controlRadius: 6
    readonly property int cardRadius: 8
    readonly property int dialogRadius: 12

    // Spacing scale on a 4 px grid (both guidelines use 4/8 px steps).
    readonly property int spaceXs: 4
    readonly property int spaceSm: 8
    readonly property int spaceMd: 12
    readonly property int spaceLg: 16
    readonly property int spaceXl: 24
    readonly property int space2xl: 32

    // Compact app chrome, with room for larger lesson and document content.
    readonly property int fontCaption: 11
    readonly property int fontSmall: 12
    readonly property int fontBody: 13
    readonly property int fontTitle: 18
    readonly property int fontHeading: 22
    readonly property int fontDisplay: 28

    // Motion: short, unobtrusive state transitions.
    readonly property int durationFast: 120
    readonly property int durationNormal: 200

    // Hairline borders and soft overlays replace Material elevation.
    readonly property int borderWidth: 1

    // Translucent state overlays for hover and pressed feedback.
    function overlay(strength) {
        const foreground = palette.foreground
        return Qt.rgba(foreground.r, foreground.g, foreground.b, strength)
    }

    function accentOverlay(strength) {
        const accent = palette.accent
        return Qt.rgba(accent.r, accent.g, accent.b, strength)
    }

    function focusRingColor() {
        return accentOverlay(0.35)
    }
}
