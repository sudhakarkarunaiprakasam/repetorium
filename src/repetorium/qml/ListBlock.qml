import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."

ColumnLayout {
    id: root
    objectName: "contentListBlock"

    property var items: []
    property bool ordered: false
    property int fontSize: 15
    property bool selectByMouse: false

    readonly property real markerWidth: ordered
        ? Math.max(fontSize * 1.2, String(Math.max(1, items.length)).length * fontSize * 0.65)
        : fontSize * 1.2

    spacing: 8

    Repeater {
        objectName: "contentListItems"
        model: root.items

        delegate: RowLayout {
            required property int index
            required property string modelData
            objectName: "contentListItem"

            spacing: 8
            Layout.fillWidth: true

            Label {
                objectName: "contentListMarker"
                text: root.ordered ? (index + 1) + "." : "\u2022"
                font.pixelSize: root.fontSize
                color: Theme.palette.foreground
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignTop
                Accessible.name: root.ordered ? (index + 1) + "." : "Bullet"
                Layout.preferredWidth: root.markerWidth
                Layout.alignment: Qt.AlignTop
            }

            MathText {
                objectName: "contentListItemText"
                text: modelData
                font.pixelSize: root.fontSize
                wrapMode: Text.WordWrap
                selectable: root.selectByMouse
                Accessible.name: modelData
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignTop
            }
        }
    }
}
