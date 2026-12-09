import QtQuick
import QtQuick.Controls
import "."

// Action button variants share hover/press feedback and an accent focus ring.
Button {
    id: control
    property string variant: "primary"
    readonly property bool primaryAction: variant === "primary" || highlighted
    readonly property bool tertiaryAction: variant === "tertiary" || flat
    highlighted: variant === "primary"
    flat: variant === "tertiary"
    hoverEnabled: true

    readonly property var brandPalette: Theme.palette

    background: Rectangle {
        radius: Theme.controlRadius
        color: !control.enabled
               ? control.tertiaryAction ? "transparent" : control.brandPalette.rowSurface
               : control.primaryAction ? control.brandPalette.primary
                 : control.tertiaryAction
                   ? control.down ? Theme.accentOverlay(0.16)
                     : control.hovered ? Theme.accentOverlay(0.08) : "transparent"
                   : control.brandPalette.controlSurface
        border.color: control.activeFocus ? control.brandPalette.accent
                      : !control.enabled ? control.brandPalette.outline
                        : control.primaryAction ? Theme.overlay(0.18)
                          : control.tertiaryAction ? "transparent"
                            : control.brandPalette.outline
        border.width: control.activeFocus ? 2 : control.tertiaryAction ? 0 : 1

        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            color: control.primaryAction ? "#ffffff" : control.brandPalette.foreground
            opacity: !control.enabled ? 0 : control.down ? 0.16 : control.hovered ? 0.10 : 0
            Behavior on opacity {
                NumberAnimation { duration: Theme.durationFast }
            }
        }

        Rectangle {
            visible: control.activeFocus
            anchors.fill: parent
            anchors.margins: -4
            radius: parent.radius + 4
            color: "transparent"
            border.color: Theme.focusRingColor()
            border.width: 2
        }
    }

    contentItem: Label {
        text: control.text
        font: control.font
        color: !control.enabled ? control.brandPalette.mutedForeground
               : control.primaryAction ? control.brandPalette.onPrimary
                 : control.tertiaryAction ? control.brandPalette.accent
                   : control.brandPalette.foreground
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
}
