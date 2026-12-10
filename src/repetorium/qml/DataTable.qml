import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."

Item {
    id: grid
    objectName: "lessonDataTable"
    property var table: null
    property string selectedTableText: ""
    property int selectionAnchorIndex: -1
    property int selectionAnchorPosition: 0
    readonly property var brandPalette: Theme.palette
    readonly property int cols: table ? table.headers.length : 1
    implicitWidth: 1
    implicitHeight: tableLayout.implicitHeight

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

    function cellsInOrder() {
        const cells = []
        for (let column = 0; column < headerCells.count; ++column)
            cells.push(headerCells.itemAt(column))
        for (let row = 0; row < tableDataRows.count; ++row) {
            const rowItem = tableDataRows.itemAt(row)
            if (!rowItem)
                continue
            for (let column = 0; column < rowItem.bodyCells.count; ++column)
                cells.push(rowItem.bodyCells.itemAt(column))
        }
        return cells
    }

    function cellAt(x, y, cells) {
        for (let index = 0; index < cells.length; ++index) {
            const cell = cells[index]
            const position = cell.mapToItem(selectionArea, 0, 0)
            if (x >= position.x && x <= position.x + cell.width
                    && y >= position.y && y <= position.y + cell.height)
                return index
        }
        return -1
    }

    function selectionPosition(cell, x, y) {
        const point = selectionArea.mapToItem(cell.textEditor, x, y)
        return cell.textEditor.positionAt(point.x, point.y)
    }

    function beginSelection(x, y) {
        const cells = cellsInOrder()
        const index = cellAt(x, y, cells)
        if (index < 0)
            return
        for (const cell of cells)
            cell.textEditor.deselect()
        selectionAnchorIndex = index
        selectionAnchorPosition = selectionPosition(cells[index], x, y)
        cells[index].textEditor.forceActiveFocus()
        updateSelection(x, y)
    }

    function updateSelection(x, y) {
        if (selectionAnchorIndex < 0)
            return
        const cells = cellsInOrder()
        const endIndex = cellAt(x, y, cells)
        if (endIndex < 0)
            return
        const endPosition = selectionPosition(cells[endIndex], x, y)
        const lowIndex = Math.min(selectionAnchorIndex, endIndex)
        const highIndex = Math.max(selectionAnchorIndex, endIndex)
        const fragments = []
        let currentRow = -2
        let rowFragments = []
        for (let index = lowIndex; index <= highIndex; ++index) {
            const cell = cells[index]
            if (cell.rowIndex !== currentRow) {
                if (rowFragments.length)
                    fragments.push(rowFragments.join("\t"))
                rowFragments = []
                currentRow = cell.rowIndex
            }
            let start = 0
            let end = cell.textEditor.length
            if (selectionAnchorIndex === endIndex && index === endIndex) {
                start = Math.min(selectionAnchorPosition, endPosition)
                end = Math.max(selectionAnchorPosition, endPosition)
            } else if (index === selectionAnchorIndex) {
                if (selectionAnchorIndex < endIndex)
                    start = selectionAnchorPosition
                else
                    end = selectionAnchorPosition
            } else if (index === endIndex) {
                if (selectionAnchorIndex < endIndex)
                    end = endPosition
                else
                    start = endPosition
            }
            if (end > start) {
                cell.textEditor.select(start, end)
                rowFragments.push(cell.textEditor.selectedText)
            } else {
                cell.textEditor.deselect()
                rowFragments.push("")
            }
        }
        if (rowFragments.length)
            fragments.push(rowFragments.join("\t"))
        selectedTableText = fragments.join("\n")
    }

    function copySelection() {
        if (selectedTableText)
            backend.copyToClipboard(selectedTableText)
    }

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
            text: parent.cellText
            textFormat: TextEdit.PlainText
            readOnly: true
            selectByMouse: true
            wrapMode: TextEdit.Wrap
            verticalAlignment: TextEdit.AlignVCenter
            font.family: Qt.application.font.family
            font.pixelSize: Qt.application.font.pixelSize
            font.weight: parent.heading ? Font.DemiBold : Font.Normal
            color: parent.textColor
            selectionColor: Qt.rgba(
                grid.brandPalette.accent.r,
                grid.brandPalette.accent.g,
                grid.brandPalette.accent.b,
                0.28
            )
            selectedTextColor: parent.textColor
            Accessible.name: parent.cellText
            Keys.onPressed: (event) => {
                if ((event.modifiers & Qt.ControlModifier)
                        && event.key === Qt.Key_C
                        && grid.selectedTableText.length > 0) {
                    grid.copySelection()
                    event.accepted = true
                }
            }
        }
    }

    ColumnLayout {
        id: tableLayout
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: 0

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

    Shortcut {
        sequence: "Ctrl+C"
        enabled: grid.selectedTableText.length > 0
        onActivated: grid.copySelection()
    }

    MouseArea {
        id: selectionArea
        objectName: "tableSelectionArea"
        anchors.fill: parent
        z: 10
        acceptedButtons: Qt.LeftButton
        preventStealing: true
        cursorShape: Qt.IBeamCursor
        onPressed: (mouse) => grid.beginSelection(mouse.x, mouse.y)
        onPositionChanged: (mouse) => {
            if (pressed)
                grid.updateSelection(mouse.x, mouse.y)
        }
        onReleased: (mouse) => grid.updateSelection(mouse.x, mouse.y)
    }
}
