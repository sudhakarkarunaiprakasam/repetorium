import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."
import "BrandColors.js" as BrandColors

ApplicationWindow {
    id: win
    width: 1280
    height: 820
    minimumWidth: 720
    minimumHeight: 640
    visible: true
    title: "Repetorium — Personal Knowledge"

    property string theme: BrandColors.normalizeTheme(
        backend.getSetting("theme", BrandColors.defaultTheme))
    property int page: 0
    readonly property var brandPalette: BrandColors.forTheme(theme)

    // The singleton is the reactive theme bus for the whole app.
    Binding { target: Theme; property: "mode"; value: win.theme }

    Component.onCompleted: {
        if (backend.getSetting("theme", BrandColors.defaultTheme) !== theme)
            backend.setSetting("theme", theme)
    }

    // One palette swap re-themes every control in the unified style.
    palette.window: brandPalette.surface
    palette.windowText: brandPalette.foreground
    palette.base: brandPalette.inputSurface
    palette.alternateBase: brandPalette.rowSurface
    palette.text: brandPalette.foreground
    palette.placeholderText: brandPalette.mutedForeground
    palette.button: brandPalette.controlSurface
    palette.buttonText: brandPalette.foreground
    palette.highlight: brandPalette.primary
    palette.highlightedText: brandPalette.onPrimary
    palette.accent: brandPalette.accent
    palette.link: brandPalette.accent
    palette.brightText: brandPalette.foreground
    palette.mid: brandPalette.rowDivider
    palette.midlight: brandPalette.rowSurface
    palette.light: brandPalette.white
    palette.dark: brandPalette.outline
    palette.shadow: "#000000"
    palette.toolTipBase: brandPalette.tooltipSurface
    palette.toolTipText: brandPalette.tooltipText
    palette.disabled.text: brandPalette.mutedForeground
    palette.disabled.windowText: brandPalette.mutedForeground
    palette.disabled.buttonText: brandPalette.mutedForeground
    palette.disabled.placeholderText: brandPalette.mutedForeground
    palette.disabled.base: brandPalette.rowSurface
    palette.disabled.button: brandPalette.rowSurface
    palette.disabled.mid: brandPalette.rowDivider
    palette.disabled.dark: brandPalette.outline
    palette.disabled.light: brandPalette.white
    palette.disabled.accent: brandPalette.mutedForeground
    palette.disabled.highlight: brandPalette.rowSurface
    palette.disabled.highlightedText: brandPalette.mutedForeground

    background: Rectangle {
        color: win.brandPalette.canvas
        onColorChanged: texture.requestPaint()
        Canvas {
            id: texture
            anchors.fill: parent
            visible: win.brandPalette.textureOpacity > 0
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            onVisibleChanged: requestPaint()
            onPaint: {
                const context = getContext("2d")
                context.reset()
                context.fillStyle = win.brandPalette.accent.toString()
                context.globalAlpha = win.brandPalette.textureOpacity
                for (let row = 0, y = 16; y < height; row++, y += 36) {
                    for (let x = 16 + (row % 2) * 18; x < width; x += 36) {
                        context.beginPath()
                        context.arc(x, y, 0.7, 0, Math.PI * 2)
                        context.fill()
                    }
                }
            }
        }
    }

    function startPractice(mode) {
        page = 1
        practice.begin(mode)
    }

    readonly property var navItems: ["Dashboard", "Skill Map", "Library", "Settings", "About and Credits"]
    readonly property var navIcons: ["layout-dashboard", "network", "book-open", "settings", "badge-info"]
    readonly property var navPageIndices: [0, 3, 4, 5, 6]

    Connections {
        target: backend
        function onContentChanged() {
            if (win.page === 2) mockTests.refresh()
        }
        function onErrorOccurred(message) {
            errorDialog.message = message
            errorDialog.copied = false
            errorDialog.open()
        }
    }

    Dialog {
        id: errorDialog
        objectName: "backendErrorDialog"
        property string message: ""
        property bool copied: false
        anchors.centerIn: Overlay.overlay
        width: Math.min(win.width - 64, 560)
        modal: true
        title: "Unable to complete action"
        standardButtons: Dialog.NoButton
        contentItem: Label {
            objectName: "backendErrorMessage"
            text: errorDialog.message
            wrapMode: Text.WrapAnywhere
        }
        footer: DialogButtonBox {
            alignment: Qt.AlignRight
            Button {
                objectName: "copyBackendError"
                text: errorDialog.copied ? "Copied" : "Copy message"
                onClicked: {
                    const result = backend.copyToClipboard(errorDialog.message)
                    errorDialog.copied = !!result.ok
                }
            }
            Button {
                text: "OK"
                onClicked: errorDialog.accept()
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        RowLayout {
            id: appToolbar
            objectName: "appToolbar"
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            Layout.leftMargin: 16
            Layout.rightMargin: 12
            spacing: 10
            ToolButton {
                id: brandDashboardButton
                objectName: "brandDashboardButton"
                Layout.preferredWidth: 32
                Layout.preferredHeight: 32
                padding: 0
                Accessible.name: "Repetorium logo — Go to Dashboard"
                ToolTip.visible: hovered
                ToolTip.text: "Go to Dashboard"
                contentItem: Image {
                    id: brandIcon
                    objectName: "brandIcon"
                    source: "icons/repetorium.svg"
                    sourceSize.width: 64
                    sourceSize.height: 64
                    fillMode: Image.PreserveAspectFit
                    Accessible.ignored: true
                }
                background: Rectangle {
                    radius: Theme.controlRadius
                    color: brandDashboardButton.down ? Theme.overlay(0.12)
                        : brandDashboardButton.hovered ? Theme.overlay(0.06) : "transparent"
                }
                onClicked: win.page = 0
            }
            Label {
                objectName: "appBrandTitle"
                text: "Repetorium"
                font.pixelSize: 18
                font.weight: Font.DemiBold
                color: win.brandPalette.foreground
            }
            Item { Layout.fillWidth: true }
            ToolButton {
                id: navigationMenuButton
                objectName: "navigationMenuButton"
                Layout.preferredWidth: 44
                Layout.preferredHeight: 44
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                Accessible.name: "Open navigation menu"
                ToolTip.visible: hovered
                ToolTip.text: "Navigate to a page"
                contentItem: Item {
                    Item {
                        objectName: "navigationMenuIcon"
                        width: 24
                        height: 24
                        anchors.centerIn: parent
                        Rectangle {
                            objectName: "navigationMenuIconTop"
                            x: 2
                            y: 4
                            width: 20
                            height: 2
                            radius: 1
                            color: win.brandPalette.foreground
                        }
                        Rectangle {
                            objectName: "navigationMenuIconMiddle"
                            x: 2
                            y: 11
                            width: 20
                            height: 2
                            radius: 1
                            color: win.brandPalette.foreground
                        }
                        Rectangle {
                            objectName: "navigationMenuIconBottom"
                            x: 2
                            y: 18
                            width: 20
                            height: 2
                            radius: 1
                            color: win.brandPalette.foreground
                        }
                    }
                }
                background: Rectangle {
                    radius: Theme.controlRadius
                    color: navigationMenuButton.down ? Theme.overlay(0.12)
                        : navigationMenuButton.hovered ? Theme.overlay(0.06) : "transparent"
                }
                onClicked: navigationMenu.open()
            }
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: win.page

            DashboardPage {
                active: win.page === 0
                onStartRequested: mode => win.startPractice(mode)
                onCaseRequested: win.page = 2
                onContentRequested: win.page = 5
            }
            PracticePage {
                id: practice
                onExitRequested: win.page = 0
            }
            MockTestPage { id: mockTests; active: win.page === 2 }
            KnowledgeMapPage { active: win.page === 3 }
            KnowledgeLibraryPage {
                active: win.page === 4
                onPlacementCheckRequested: win.startPractice("diagnostic")
            }
            SettingsPage {
                active: win.page === 5
                appearanceTheme: win.theme
                onThemeChosen: t => win.theme = t
            }
            AboutCreditsPage {}
        }
    }

    Menu {
        id: navigationMenu
        objectName: "navigationMenu"
        parent: Overlay.overlay
        x: win.width - width - 12
        y: appToolbar.height
        width: 240
        padding: 4
        palette.window: win.brandPalette.surface
        palette.windowText: win.brandPalette.foreground
        palette.text: win.brandPalette.foreground
        palette.button: win.brandPalette.surface
        palette.buttonText: win.brandPalette.foreground
        palette.highlight: win.brandPalette.controlSurface
        palette.highlightedText: win.brandPalette.accent
        background: Rectangle {
            radius: Theme.controlRadius
            color: win.brandPalette.surface
            border.color: win.brandPalette.rowDivider
            border.width: Theme.borderWidth
        }
        Repeater {
            objectName: "navigationMenuItems"
            model: win.navItems
            delegate: MenuItem {
                id: navigationMenuItem
                objectName: "menuItem" + index
                required property string modelData
                required property int index
                text: modelData
                icon.source: "icons/" + win.navIcons[index] + ".svg"
                icon.width: 20
                icon.height: 20
                icon.color: win.page === win.navPageIndices[index]
                    ? Theme.palette.accent : Theme.palette.foreground
                highlighted: win.page === win.navPageIndices[index]
                hoverEnabled: true
                palette.text: win.brandPalette.foreground
                palette.highlightedText: win.brandPalette.accent
                background: Rectangle {
                    radius: Theme.controlRadius
                    color: navigationMenuItem.highlighted
                        ? Theme.overlay(0.10)
                        : navigationMenuItem.hovered ? Theme.overlay(0.06) : "transparent"
                }
                Accessible.name: modelData
                onTriggered: {
                    win.page = win.navPageIndices[index]
                    navigationMenu.close()
                }
            }
        }
    }
}
