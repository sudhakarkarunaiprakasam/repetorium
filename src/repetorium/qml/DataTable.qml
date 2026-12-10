import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."

Item {
    id: grid
    objectName: "lessonDataTable"
    implicitWidth: 1
    implicitHeight: tableLayout.implicitHeight
    property var table: null
    readonly property string selectedTableText: selectionSurface.selectedText
    readonly property var brandPalette: Theme.palette
    readonly property int cols: table ? table.headers.length : 1

    function columnShare(columnIndex) {
        if (!table || !cols)
            return 1
        let weights = table.headers.map((header, index) => {
            let longest = String(header).length
            for (const row of table.rows)
                longest = Math.max(longest, String(row[index] ?? "").length)
            return Math.max(1, Math.min(longest, 64))
        })
        const totalWeight = weights.reduce((sum, weight) => sum + weight, 0)
        const baseShare = Math.min(0.18, 0.8 / cols)
        return baseShare + (1 - baseShare * cols) * weights[columnIndex] / totalWeight
    }

    function escapeHtml(value) {
        return String(value).replace(/&/g, "&amp;").replace(/</g, "&lt;")
            .replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;")
    }

    function renderSelectionTable() {
        if (!table)
            return ""
        let result = '<table width="100%" border="0" cellspacing="0" cellpadding="10"><colgroup>'
        for (let column = 0; column < cols; ++column)
            result += '<col width="' + (columnShare(column) * 100).toFixed(2) + '%">'
        result += "</colgroup><tbody><tr>"
        for (const header of table.headers)
            result += '<td valign="middle"><p style="margin:0"><font color="'
                + brandPalette.onPrimary + '"><b>' + escapeHtml(header)
                + "</b></font></p></td>"
        result += "</tr>"
        for (const row of table.rows) {
            result += "<tr>"
            for (const cell of row)
                result += '<td valign="middle"><p style="margin:0"><font color="'
                    + brandPalette.foreground + '">' + escapeHtml(cell) + "</font></p></td>"
            result += "</tr>"
        }
        return result + "</tbody></table>"
    }

    ColumnLayout {
        id: tableLayout
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: 0

    component TableCell: Item {
        objectName: (heading ? "lessonTableHeaderCell_" : "lessonTableBodyCell_")
            + columnIndex
        property int columnIndex: 0
        property int rowIndex: -1
        property string cellText: ""
        property bool heading: false
        property alias textEditor: cellTextRenderer
        property color textColor: heading
            ? grid.brandPalette.onPrimary : grid.brandPalette.foreground
        property color fillColor: heading
            ? grid.brandPalette.primary : grid.brandPalette.rowSurface
        readonly property real cellPadding: 10
        implicitHeight: Math.max(cellTextRenderer.implicitHeight + cellPadding * 2, 36)
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.preferredWidth: grid.width * grid.columnShare(columnIndex)
        Layout.minimumWidth: 0

        Rectangle {
            anchors.fill: parent
            color: parent.fillColor
            Rectangle {
                visible: !parent.parent.heading
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: 1
                color: grid.brandPalette.rowDivider
            }
        }
        TextEdit {
            id: cellTextRenderer
            objectName: parent.heading ? "lessonTableHeaderText" : "lessonTableCellText"
            anchors.fill: parent
            anchors.margins: parent.cellPadding
            opacity: 0
            text: parent.cellText
            textFormat: TextEdit.PlainText
            readOnly: true
            selectByMouse: false
            wrapMode: TextEdit.Wrap
            verticalAlignment: TextEdit.AlignVCenter
            font.family: selectionSurface.font.family
            font.pixelSize: selectionSurface.font.pixelSize
            font.weight: parent.heading ? Font.DemiBold : Font.Normal
            color: parent.textColor
            selectionColor: Theme.palette.primary
            selectedTextColor: Theme.palette.onPrimary
            Accessible.name: parent.cellText
        }
    }

    RowLayout {
        objectName: "tableHeaderCells"
        property int cellCount: grid.cols
        Layout.fillWidth: true
        spacing: 0
        Repeater {
            id: headerCells
            objectName: "tableHeaderCellRepeater"
            model: grid.table ? grid.table.headers : []
            delegate: TableCell {
                required property string modelData
                required property int index
                columnIndex: index
                rowIndex: -1
                cellText: modelData
                heading: true
            }
        }
    }

    Repeater {
        id: tableDataRows
        objectName: "tableDataRows"
        model: grid.table ? grid.table.rows : []
        delegate: RowLayout {
            id: dataRow
            objectName: "tableDataRow"
            property alias bodyCells: tableBodyCells
            required property var modelData
            required property int index
            Layout.fillWidth: true
            spacing: 0

            Repeater {
                id: tableBodyCells
                objectName: "tableBodyCells"
                model: dataRow.modelData
                delegate: TableCell {
                    required property var modelData
                    required property int index
                    columnIndex: index
                    rowIndex: dataRow.index
                    cellText: String(modelData)
                }
            }
        }
        }
    }

    TextEdit {
        id: selectionSurface
        objectName: "tableSelectionSurface"
        anchors.fill: parent
        z: 10
        text: grid.renderSelectionTable()
        textFormat: TextEdit.RichText
        readOnly: true
        selectByMouse: true
        wrapMode: TextEdit.Wrap
        font: Qt.application.font
        color: grid.brandPalette.foreground
        selectionColor: grid.brandPalette.accent
        selectedTextColor: grid.brandPalette.onPrimary
    }
}
