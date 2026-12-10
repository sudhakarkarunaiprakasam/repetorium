import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."
import "BrandColors.js" as BrandColors

Item {
    id: root

    property bool active: false
    property var graph: ({ nodes: [], edges: [] })
    property string graphLayoutKey: ""
    property string visibleLayoutKey: ""
    property var positions: ({})
    property string pendingFocusNodeId: ""
    property var selected: null
    property var selectedDetails: ({ lesson: [] })
    property string searchText: ""
    property string categoryFilter: "All categories"
    property string domainFilter: "All domains"
    property string reflectionMessage: ""
    property real zoom: 1
    property real panX: 0
    property real panY: 0
    property bool autoFit: true
    property bool boxZooming: false
    property point boxZoomStart: Qt.point(0, 0)
    property point boxZoomEnd: Qt.point(0, 0)
    property real mapWidth: 960
    property real mapHeight: 640
    readonly property int nodeCardWidth: 126
    readonly property int nodeCardHeight: 46
    readonly property int nodeColumnGap: 12
    readonly property int nodeRowGap: 12
    readonly property real minimumZoom: 0.08
    readonly property real maximumZoom: 3
    readonly property real connectionRevealZoom: 1.1
    readonly property int gridColumns: bestGridColumns(
        visibleNodes.length, viewport.width, viewport.height)
    readonly property var brandPalette: Theme.palette
    readonly property var statusColors: BrandColors.mapStatusColors(Theme.mode)
    readonly property var statusLabels: ({
        mastered: "Mastered",
        due: "Review due",
        learning: "In progress",
        available: "Ready to learn",
        locked: "Locked"
    })
    readonly property var statusOrder: ["mastered", "due", "learning", "available", "locked"]
    readonly property var categories: ["All categories"].concat(
        [...new Set(graph.nodes.map(node => node.category))].sort())
    readonly property var domains: ["All domains"].concat(
        [...new Set(graph.nodes.reduce((all, node) => all.concat(node.domains || []), []))].sort())
    readonly property var filteredNodes: graph.nodes.filter(node =>
        (categoryFilter === "All categories" || node.category === categoryFilter)
        && (domainFilter === "All domains" || (node.domains || []).includes(domainFilter)))
    readonly property var searchIndex: {
        const indexed = {}
        for (const node of graph.nodes) {
            indexed[node.id] = [
                node.title, node.category, node.description, node.definition,
                ...(node.domains || []), ...(node.sources || [])
            ].map(value => String(value || "").toLowerCase()).join("\n")
        }
        return indexed
    }
    readonly property string normalizedSearchQuery: searchText.trim().toLowerCase()
    readonly property var matchingNodes: normalizedSearchQuery
        ? filteredNodes.filter(node =>
            (searchIndex[node.id] || "").includes(normalizedSearchQuery))
        : filteredNodes
    readonly property var nodesById: {
        const indexed = {}
        for (const node of graph.nodes) indexed[node.id] = node
        return indexed
    }
    readonly property var visibleNodes: categoryFilter === "All categories"
        && domainFilter === "All domains"
        ? graph.nodes : prerequisiteContext(filteredNodes)
    readonly property var visibleNodeIds: new Set(visibleNodes.map(node => node.id))
    readonly property var searchMatchIds: new Set(matchingNodes.map(node => node.id))
    readonly property var visibleEdges: {
        const edges = []
        const seen = new Set()
        const addEdge = (from, to) => {
            if (!visibleNodeIds.has(from) || !visibleNodeIds.has(to)) return
            const key = from + "\u001f" + to
            if (seen.has(key)) return
            seen.add(key)
            edges.push({ from: from, to: to, kind: "prerequisite" })
        }
        for (const edge of graph.edges || [])
            if (!edge.kind || edge.kind === "prerequisite") addEdge(edge.from, edge.to)
        for (const node of visibleNodes)
            for (const prerequisite of node.prerequisites || [])
                addEdge(typeof prerequisite === "string" ? prerequisite : prerequisite.id, node.id)
        return edges
    }
    readonly property var relationLevels: {
        const levels = {}
        if (!selected) return levels
        levels[selected.id] = "selected"
        for (const edge of visibleEdges) {
            if (edge.from === selected.id) levels[edge.to] = "connected"
            if (edge.to === selected.id) levels[edge.from] = "connected"
        }
        return levels
    }
    readonly property var displayedEdges: selected
        ? visibleEdges.filter(edge => edge.from === selected.id || edge.to === selected.id)
        : zoom >= connectionRevealZoom ? visibleEdges : []
    readonly property int matchCount: matchingNodes.length
    readonly property int contextCount: visibleNodes.length - filteredNodes.length
    readonly property bool hasSearchQuery: normalizedSearchQuery.length > 0
    readonly property bool hasActiveFilters: searchText.trim().length > 0
        || categoryFilter !== "All categories" || domainFilter !== "All domains"
    readonly property var statusCounts: countStatuses(graph.nodes)
    readonly property int completedCount: statusCounts.mastered + statusCounts.due
    readonly property int overallProgress: graph.nodes.length
        ? Math.round(completedCount * 100 / graph.nodes.length) : 0
    readonly property var nextSkill: chooseNextSkill(matchingNodes)

    onGraphChanged: {
        graphLayoutKey = graphStructureKey(graph)
        Qt.callLater(() => root.updateGraphLayout())
    }
    onVisibleNodesChanged: {
        if (selected && !visibleNodes.some(node => node.id === selected.id))
            selected = null
        autoFit = true
        Qt.callLater(() => root.updateGraphLayout())
    }
    onGridColumnsChanged: updateGraphLayout()
    onZoomChanged: edgeCanvas.requestPaint()
    onPanXChanged: edgeCanvas.requestPaint()
    onPanYChanged: edgeCanvas.requestPaint()
    onSelectedChanged: {
        edgeCanvas.requestPaint()
        reflectionMessage = ""
        reflectionNotes.text = selected ? backend.learningReflection(selected.id) : ""
        if (!selected) {
            selectedDetails = ({ lesson: [] })
            if (lessonDialog.visible) lessonDialog.close()
        }
    }
    onActiveChanged: if (active) refresh()

    function countStatuses(nodes) {
        const counts = { mastered: 0, due: 0, learning: 0, available: 0, locked: 0 }
        for (const node of nodes || [])
            if (counts[node.status] !== undefined) counts[node.status]++
        return counts
    }

    function chooseNextSkill(nodes) {
        const dueReview = nodes.find(node => node.status === "due")
        if (dueReview) return dueReview
        for (const status of ["available", "learning"]) {
            const skill = nodes.find(
                node => node.status === status && node.lessonScheduled !== false
            )
            if (skill) return skill
        }
        return null
    }

    function displayStatus(node) {
        if (node.status === "due")
            return node.packArchived ? "Review due · archived pack" : statusLabels.due
        if (!node.lessonScheduled && ["available", "learning"].includes(node.status))
            return node.packArchived ? "Archived · reviews continue" : "Not scheduled"
        return statusLabels[node.status]
    }

    function nextActionLabel(skill) {
        if (!skill) return ""
        if (skill.status === "due") return "Review"
        if (skill.status === "learning") return "Continue"
        return "Next"
    }

    function accessibleSkillName(node) {
        const packState = node.packArchived
            ? ". Archived learning pack; reviews continue"
            : !node.lessonScheduled
                ? ". Not scheduled for new lessons; reviews continue"
                : ""
        return node.title + ". " + displayStatus(node) + packState
            + ". Learning pack: " + (node.learningPack || "Personal Library")
            + ". Strand: " + strandName(node)
            + ". Prerequisites: "
            + (prerequisiteTitles(node).length
                ? prerequisiteTitles(node).join(", ") : "none")
            + (relationLevels[node.id]
                ? ". " + (relationLevels[node.id] === "selected"
                    ? "Selected skill" : "Connected skill") : "")
    }

    function strandName(node) {
        return String(node.category || "Skills").replace(/[_-]+/g, " ")
            .replace(/(^|\s)([a-z])/g, (match, separator, letter) =>
                separator + letter.toUpperCase())
    }

    function graphStructureKey(data) {
        const nodeIds = (data.nodes || []).map(node => String(node.id)).sort()
        const edgeIds = (data.edges || []).map(edge => [
            String(edge.from), String(edge.to), String(edge.kind || ""),
            edge.strength == null ? "" : String(edge.strength)
        ].join("|")).sort()
        return nodeIds.join("\u001f") + "\u001e" + edgeIds.join("\u001f")
    }

    function bestGridColumns(nodeCount, availableWidth, availableHeight) {
        const minimumColumns = Math.min(4, Math.max(1, nodeCount))
        const maximumColumns = Math.min(
            nodeCount > 50 ? 32 : 10, Math.max(4, nodeCount))
        let bestColumns = minimumColumns
        let bestScale = 0
        for (let columns = minimumColumns; columns <= maximumColumns; columns++) {
            const rows = Math.ceil(nodeCount / columns)
            const width = 48 + columns * nodeCardWidth
                + Math.max(0, columns - 1) * nodeColumnGap
            const height = 48 + rows * nodeCardHeight
                + Math.max(0, rows - 1) * nodeRowGap
            const scale = Math.max(minimumZoom, Math.min(1,
                (availableWidth - 32) / Math.max(1, width),
                (availableHeight - 32) / Math.max(1, height)))
            if (scale > bestScale) {
                bestScale = scale
                bestColumns = columns
            }
        }
        return bestColumns
    }

    function updateGraphLayout() {
        const key = visibleNodes.map(node => [
            String(node.id), String(node.category || ""), String(node.depth || "")
        ].join("|")).join("\u001f") + "\u001e" + gridColumns + "\u001e"
            + visibleEdges.map(edge => edge.from + "|" + edge.to).join("\u001f")
        graphLayoutKey = graphStructureKey(graph)
        if (key === visibleLayoutKey) {
            edgeCanvas.requestPaint()
            return
        }
        visibleLayoutKey = key
        const layout = clusteredSkillPositions(visibleNodes, gridColumns)
        positions = layout.positions
        mapWidth = layout.width
        mapHeight = layout.height
        edgeCanvas.requestPaint()
        scheduleFit()
    }

    function clusteredSkillPositions(nodes, columns) {
        const orderedNodes = nodes.map((node, index) => ({ node, index }))
        if (nodes.length > 50) {
            orderedNodes.sort((first, second) =>
                String(first.node.category || "").localeCompare(
                    String(second.node.category || ""))
                || Number(first.node.depth || 0) - Number(second.node.depth || 0)
                || first.index - second.index)
        }

        const points = orderedNodes.map((entry, index) => ({
            node: entry.node,
            x: 24 + (index % columns) * (nodeCardWidth + nodeColumnGap),
            y: 24 + Math.floor(index / columns) * (nodeCardHeight + nodeRowGap)
        }))
        const pointById = {}
        const categoryPoints = {}
        points.forEach(point => {
            pointById[point.node.id] = point
            const category = String(point.node.category || "")
            if (!categoryPoints[category]) categoryPoints[category] = []
            categoryPoints[category].push(point)
        })
        const springs = visibleEdges
            .map(edge => [pointById[edge.from], pointById[edge.to]])
            .filter(pair => pair[0] && pair[1])
        const minimumX = nodeCardWidth + nodeColumnGap
        const minimumY = nodeCardHeight + nodeRowGap

        for (let iteration = 0; iteration < 16; iteration++) {
            for (const [first, second] of springs) {
                const dx = second.x - first.x
                const dy = second.y - first.y
                const distance = Math.hypot(dx, dy)
                const targetDistance = minimumX * 1.35
                if (!distance || distance <= targetDistance) continue
                const strength = Math.min(4, (distance - targetDistance) * 0.025)
                first.x += dx / distance * strength
                first.y += dy / distance * strength
                second.x -= dx / distance * strength
                second.y -= dy / distance * strength
            }

            for (const members of Object.values(categoryPoints)) {
                let centerX = 0
                let centerY = 0
                for (const point of members) {
                    centerX += point.x
                    centerY += point.y
                }
                centerX /= members.length
                centerY /= members.length
                for (const point of members) {
                    point.x += Math.max(-1.5, Math.min(1.5, (centerX - point.x) * 0.025))
                    point.y += Math.max(-1.5, Math.min(1.5, (centerY - point.y) * 0.025))
                }
            }

        }

        let minX = Infinity
        let minY = Infinity
        for (const point of points) {
            minX = Math.min(minX, point.x)
            minY = Math.min(minY, point.y)
        }
        const offsetX = 24 - minX
        const offsetY = 24 - minY
        const occupiedCells = new Set()
        const pointCells = {}
        const maxRows = points.length
        for (const point of points) {
            const targetColumn = Math.max(0, Math.min(columns - 1,
                Math.round((point.x + offsetX - 24) / minimumX)))
            const targetRow = Math.max(0,
                Math.round((point.y + offsetY - 24) / minimumY))
            let radius = 0
            let placed = false
            while (!placed && radius <= maxRows) {
                let bestCell = null
                let bestDistance = Infinity
                for (let row = Math.max(0, targetRow - radius);
                        row <= targetRow + radius; row++) {
                    for (let column = 0; column < columns; column++) {
                        if (Math.abs(column - targetColumn) + Math.abs(row - targetRow)
                                !== radius) continue
                        const cellKey = column + ":" + row
                        if (occupiedCells.has(cellKey)) continue
                        const dx = column * minimumX - (point.x + offsetX - 24)
                        const dy = row * minimumY - (point.y + offsetY - 24)
                        const distance = dx * dx + dy * dy
                        if (distance < bestDistance) {
                            bestDistance = distance
                            bestCell = { column, row, key: cellKey }
                        }
                    }
                }
                if (bestCell) {
                    occupiedCells.add(bestCell.key)
                    pointCells[point.node.id] = bestCell
                    placed = true
                } else {
                    radius++
                }
            }
        }

        let maxX = 0
        let maxY = 0
        const updatedPositions = {}
        for (const point of points) {
            const cell = pointCells[point.node.id]
            const x = 24 + cell.column * minimumX
            const y = 24 + cell.row * minimumY
            updatedPositions[point.node.id] = { x, y }
            maxX = Math.max(maxX, x + nodeCardWidth)
            maxY = Math.max(maxY, y + nodeCardHeight)
        }
        return {
            positions: updatedPositions,
            width: points.length ? maxX + 24 : 48,
            height: points.length ? maxY + 24 : 48
        }
    }

    function scheduleFit() {
        Qt.callLater(() => {
            if (autoFit) fitGraph()
        })
    }

    function prerequisiteContext(matches) {
        const parents = {}
        for (const node of graph.nodes) {
            parents[node.id] = new Set((node.prerequisites || []).map(prerequisite =>
                typeof prerequisite === "string" ? prerequisite : prerequisite.id))
        }
        for (const edge of graph.edges || [])
            if ((!edge.kind || edge.kind === "prerequisite") && parents[edge.to])
                parents[edge.to].add(edge.from)
        const included = new Set()
        const pending = matches.map(node => node.id)
        while (pending.length > 0) {
            const nodeId = pending.pop()
            if (included.has(nodeId) || !nodesById[nodeId]) continue
            included.add(nodeId)
            for (const parentId of parents[nodeId]) pending.push(parentId)
        }
        return graph.nodes.filter(node => included.has(node.id))
    }

    function prerequisiteTitles(node) {
        const ids = new Set((node.prerequisites || []).map(prerequisite =>
            typeof prerequisite === "string" ? prerequisite : prerequisite.id))
        for (const edge of graph.edges || [])
            if ((!edge.kind || edge.kind === "prerequisite") && edge.to === node.id) ids.add(edge.from)
        const titles = []
        for (const nodeId of ids) {
            const parent = nodesById[nodeId]
            const detail = (node.prerequisites || []).find(prerequisite =>
                typeof prerequisite === "object" && prerequisite.id === nodeId)
            titles.push(parent ? parent.title : (detail ? detail.title : nodeId))
        }
        return titles
    }

    function focusNode(nodeId) {
        const index = visibleNodes.findIndex(node => node.id === nodeId)
        if (index < 0) return
        const loader = nodeRepeater.itemAt(index)
        if (loader && loader.item) {
            loader.item.forceActiveFocus()
            pendingFocusNodeId = ""
        } else {
            pendingFocusNodeId = nodeId
        }
    }

    function focusNextSkill() {
        if (!nextSkill) return
        selected = nextSkill
        const point = positions[nextSkill.id]
        if (!point) return
        zoom = Math.max(zoom, Math.min(1, maximumZoom))
        panX = viewport.width / 2 - (point.x + nodeCardWidth / 2) * zoom
        panY = viewport.height / 2 - (point.y + nodeCardHeight / 2) * zoom
        autoFit = false
        focusNode(nextSkill.id)
    }

    function refresh() {
        const updated = backend.knowledgeMap()
        if (!updated || updated.error) return
        if (graphStructureKey(updated) !== graphLayoutKey) {
            searchText = ""
            categoryFilter = "All categories"
            domainFilter = "All domains"
        }
        graph = updated
        graphLayoutKey = graphStructureKey(updated)
        if (!categories.includes(categoryFilter)) categoryFilter = "All categories"
        if (!domains.includes(domainFilter)) domainFilter = "All domains"
        if (selected) selected = visibleNodes.find(node => node.id === selected.id) || null
    }

    function scheduleRefresh() {
        if (active) mapRefresh.restart()
    }

    function openSelectedLesson() {
        if (!selected) return
        const details = selected.lesson !== undefined
            ? { lesson: selected.lesson }
            : backend.knowledgeMapSkillDetails(selected.id)
        selectedDetails = { lesson: details.lesson || [] }
        reflectionNotes.text = backend.learningReflection(selected.id)
        lessonDialog.open()
    }

    function zoomAt(factor, anchorX, anchorY) {
        const nextZoom = Math.max(minimumZoom, Math.min(maximumZoom, zoom * factor))
        panX = anchorX - (anchorX - panX) * nextZoom / zoom
        panY = anchorY - (anchorY - panY) * nextZoom / zoom
        zoom = nextZoom
        autoFit = false
    }

    function zoomBy(factor) {
        zoomAt(factor, viewport.width / 2, viewport.height / 2)
    }

    function fitGraph() {
        if (viewport.width <= 0 || viewport.height <= 0) return
        zoom = Math.max(minimumZoom, Math.min(1,
            (viewport.width - 32) / Math.max(1, mapWidth),
            (viewport.height - 32) / Math.max(1, mapHeight)))
        panX = (viewport.width - mapWidth * zoom) / 2
        panY = (viewport.height - mapHeight * zoom) / 2
        autoFit = true
    }

    function zoomToBox(x, y, width, height) {
        if (width < 8 || height < 8 || zoom <= 0) return
        const factor = Math.min(viewport.width / width, viewport.height / height)
        const nextZoom = Math.max(minimumZoom, Math.min(maximumZoom, zoom * factor))
        const actualFactor = nextZoom / zoom
        panX = (panX - x) * actualFactor
            + (viewport.width - width * actualFactor) / 2
        panY = (panY - y) * actualFactor
            + (viewport.height - height * actualFactor) / 2
        zoom = nextZoom
        autoFit = false
    }

    Timer {
        id: mapRefresh
        interval: 0
        onTriggered: if (root.active) root.refresh()
    }

    Connections {
        target: backend
        function onContentChanged() { root.scheduleRefresh() }
        function onProgressChanged() { root.scheduleRefresh() }
    }

    Shortcut {
        sequences: ["Escape"]
        context: Qt.ApplicationShortcut
        enabled: root.active && !!root.selected
        onActivated: root.selected = null
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 6

        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            Layout.topMargin: 12
            Label {
                text: "Skill Map"
                font.pixelSize: 22
                font.weight: Font.DemiBold
                Layout.fillWidth: true
            }
            Button {
                objectName: "mapNextSkill"
                visible: !!root.nextSkill
                enabled: !!root.nextSkill
                text: root.nextSkill
                    ? root.nextActionLabel(root.nextSkill) + ": " + root.nextSkill.title : ""
                Accessible.name: root.nextSkill
                    ? root.nextActionLabel(root.nextSkill) + " skill: " + root.nextSkill.title : ""
                onClicked: root.focusNextSkill()
            }
            BrandActionButton {
                objectName: "mapClearFilters"
                variant: "tertiary"
                text: "Reset"
                enabled: root.hasActiveFilters
                Accessible.name: "Clear Skill Map filters"
                font.pixelSize: 11
                onClicked: {
                    root.searchText = ""
                    root.categoryFilter = "All categories"
                    root.domainFilter = "All domains"
                }
            }
            BrandActionButton {
                objectName: "mapOpenLesson"
                variant: "primary"
                text: "Open Lesson"
                enabled: !!root.selected
                opacity: root.selected ? 1 : 0
                onClicked: root.openSelectedLesson()
                Accessible.name: "Open selected skill lesson"
            }
        }

        GridLayout {
            columns: width >= 480 ? 3 : 1
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            columnSpacing: 8
            rowSpacing: 6
            TextField {
                objectName: "mapSearch"
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                implicitHeight: 38
                topPadding: 8
                bottomPadding: 8
                font.pixelSize: 12
                placeholderText: "Search skills"
                placeholderTextColor: root.brandPalette.mutedForeground
                text: root.searchText
                onTextEdited: root.searchText = text
                Accessible.name: "Search skills"
            }
            ComboBox {
                objectName: "mapCategoryFilter"
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                implicitHeight: 38
                topPadding: 0
                bottomPadding: 0
                font.pixelSize: 12
                model: root.categories
                currentIndex: Math.max(0, root.categories.indexOf(root.categoryFilter))
                onActivated: root.categoryFilter = currentText
                Accessible.name: "Skill category"
            }
            ComboBox {
                objectName: "mapDomainFilter"
                Layout.fillWidth: true
                Layout.minimumWidth: 0
                implicitHeight: 38
                font.pixelSize: 12
                model: root.domains
                currentIndex: Math.max(0, root.domains.indexOf(root.domainFilter))
                onActivated: root.domainFilter = currentText
                Accessible.name: "Knowledge domain"
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            spacing: 10
            Label {
                objectName: "mapResultCount"
                text: root.selected
                    ? "Skill connections from " + root.selected.title
                        + " highlighted; activate again or press Escape to clear"
                    : root.hasSearchQuery
                        ? root.matchCount + " matching skills highlighted; "
                            + root.visibleNodes.length + " skills shown"
                    : root.hasActiveFilters
                        ? root.matchCount + " matching skills; " + root.contextCount
                            + " prerequisites shown"
                        : root.graph.nodes.length + " skills; " + root.visibleEdges.length
                            + " prerequisites"
                font.pixelSize: 11
                color: root.brandPalette.mutedForeground
                elide: Text.ElideRight
                Layout.fillWidth: true
            }
            Label {
                objectName: "mapMasterySummary"
                text: root.completedCount + " / " + root.graph.nodes.length
                    + " learned (" + root.statusCounts.due + " due for review, "
                    + root.overallProgress + "%)"
                font.pixelSize: 11
                color: root.statusColors.mastered
            }
            Rectangle {
                objectName: "mapMasteryProgress"
                Layout.preferredWidth: 120
                Layout.preferredHeight: 7
                radius: 4
                color: root.brandPalette.rowDivider
                Rectangle {
                    width: parent.width * root.overallProgress / 100
                    height: parent.height
                    radius: parent.radius
                    color: root.statusColors.mastered
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            implicitHeight: legendFlow.implicitHeight
            Layout.preferredHeight: implicitHeight
            Flow {
                id: legendFlow
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                spacing: 6
                Repeater {
                    model: root.statusOrder
                    delegate: Rectangle {
                        required property string modelData
                        implicitWidth: legendContent.implicitWidth + 12
                        implicitHeight: 26
                        width: implicitWidth
                        height: implicitHeight
                        radius: 13
                        color: root.brandPalette.mapLegend.background
                        border.color: root.brandPalette.mapLegend.border
                        border.width: 1
                        RowLayout {
                            id: legendContent
                            anchors.fill: parent
                            anchors.leftMargin: 6
                            anchors.rightMargin: 6
                            spacing: 6
                            Rectangle {
                                width: 10
                                height: width
                                radius: width / 2
                                color: modelData === "locked"
                                    ? "transparent" : root.statusColors[modelData]
                                border.color: modelData === "locked"
                                    ? root.brandPalette.mapLegend.indicatorBorder : color
                                border.width: modelData === "locked" ? 1 : 0
                            }
                            Label {
                                text: root.statusLabels[modelData]
                                color: root.brandPalette.mapLegend.foreground
                                font.pixelSize: 12
                                font.weight: Font.Medium
                            }
                        }
                    }
                }
            }
        }

        Label {
            visible: root.matchCount === 0
            text: "No matching skills"
            font.pixelSize: 12
            Layout.leftMargin: 16
        }

        Rectangle {
            id: viewport
            objectName: "mapViewport"
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 16
            Layout.topMargin: 4
            clip: true
            color: Theme.palette.canvas
            border.color: root.brandPalette.outline
            radius: Theme.cardRadius
            onWidthChanged: {
                root.updateGraphLayout()
                root.scheduleFit()
            }
            onHeightChanged: root.scheduleFit()

            MouseArea {
                id: panArea
                objectName: "mapPanHandler"
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton
                hoverEnabled: true
                preventStealing: true
                z: 1
                property real lastX: 0
                property real lastY: 0
                cursorShape: pressed ? Qt.ClosedHandCursor : Qt.OpenHandCursor
                onPressed: mouse => {
                    lastX = mouse.x
                    lastY = mouse.y
                    root.autoFit = false
                }
                onPositionChanged: mouse => {
                    if (!pressed) return
                    root.panX += mouse.x - lastX
                    root.panY += mouse.y - lastY
                    lastX = mouse.x
                    lastY = mouse.y
                }
            }
            WheelHandler {
                target: null
                acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
                onWheel: event => {
                    const steps = event.pixelDelta.y
                        ? event.pixelDelta.y / 40 : event.angleDelta.y / 120
                    if (steps) root.zoomAt(Math.pow(1.25, steps), event.x, event.y)
                    event.accepted = true
                }
            }
            MouseArea {
                id: boxZoomArea
                objectName: "mapBoxZoomHandler"
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton
                preventStealing: true
                z: 3
                onPressed: mouse => {
                    if (!(mouse.modifiers & Qt.ShiftModifier)) {
                        mouse.accepted = false
                        return
                    }
                    root.boxZooming = true
                    root.boxZoomStart = Qt.point(mouse.x, mouse.y)
                    root.boxZoomEnd = root.boxZoomStart
                    root.autoFit = false
                }
                onPositionChanged: mouse => {
                    if (root.boxZooming)
                        root.boxZoomEnd = Qt.point(mouse.x, mouse.y)
                }
                onReleased: mouse => {
                    if (!root.boxZooming) return
                    root.boxZoomEnd = Qt.point(mouse.x, mouse.y)
                    const x = Math.min(root.boxZoomStart.x, root.boxZoomEnd.x)
                    const y = Math.min(root.boxZoomStart.y, root.boxZoomEnd.y)
                    root.zoomToBox(
                        x, y,
                        Math.abs(root.boxZoomEnd.x - root.boxZoomStart.x),
                        Math.abs(root.boxZoomEnd.y - root.boxZoomStart.y))
                    root.boxZooming = false
                }
                onCanceled: root.boxZooming = false
            }
            Rectangle {
                objectName: "mapZoomBox"
                visible: root.boxZooming
                x: Math.min(root.boxZoomStart.x, root.boxZoomEnd.x)
                y: Math.min(root.boxZoomStart.y, root.boxZoomEnd.y)
                width: Math.abs(root.boxZoomEnd.x - root.boxZoomStart.x)
                height: Math.abs(root.boxZoomEnd.y - root.boxZoomStart.y)
                color: Theme.accentOverlay(0.12)
                border.color: root.brandPalette.accent
                border.width: 1
                z: 4
            }
            Canvas {
                id: edgeCanvas
                objectName: "mapEdgesCanvas"
                anchors.fill: parent
                z: 0
                property color prerequisiteColor: root.brandPalette.connection
                onPrerequisiteColorChanged: requestPaint()
                onPaint: {
                    const ctx = getContext("2d")
                    ctx.reset()
                    for (let edgeIndex = 0; edgeIndex < root.displayedEdges.length; edgeIndex++) {
                        const edge = root.displayedEdges[edgeIndex]
                        const from = root.positions[edge.from]
                        const to = root.positions[edge.to]
                        if (!from || !to) continue
                        const highlighted = !!root.selected
                        ctx.strokeStyle = highlighted
                            ? root.brandPalette.accent.toString()
                            : prerequisiteColor.toString()
                        ctx.globalAlpha = highlighted
                            ? 0.72 : root.zoom >= root.connectionRevealZoom ? 0.22 : 0.08
                        ctx.lineWidth = highlighted ? 1.5 : 1
                        ctx.lineCap = "round"
                        ctx.lineJoin = "round"
                        const startCenterX = from.x + root.nodeCardWidth / 2
                        const startCenterY = from.y + root.nodeCardHeight / 2
                        const endCenterX = to.x + root.nodeCardWidth / 2
                        const endCenterY = to.y + root.nodeCardHeight / 2
                        const dx = endCenterX - startCenterX
                        const dy = endCenterY - startCenterY
                        const boundaryScale = Math.sqrt(
                            Math.pow(dx / (root.nodeCardWidth / 2), 2)
                            + Math.pow(dy / (root.nodeCardHeight / 2), 2))
                        if (!boundaryScale) continue
                        const startX = root.panX
                            + (startCenterX + dx / boundaryScale) * root.zoom
                        const startY = root.panY
                            + (startCenterY + dy / boundaryScale) * root.zoom
                        const endX = root.panX
                            + (endCenterX - dx / boundaryScale) * root.zoom
                        const endY = root.panY
                            + (endCenterY - dy / boundaryScale) * root.zoom
                        const curveDistance = Math.hypot(endX - startX, endY - startY)
                        if (!curveDistance) continue
                        const normalX = -(endY - startY) / curveDistance
                        const normalY = (endX - startX) / curveDistance
                        const curveOffset = Math.min(24, curveDistance * 0.12)
                            * (edgeIndex % 2 ? -1 : 1)
                        const control1X = startX + (endX - startX) * 0.35
                            + normalX * curveOffset
                        const control1Y = startY + (endY - startY) * 0.35
                            + normalY * curveOffset
                        const control2X = startX + (endX - startX) * 0.65
                            + normalX * curveOffset
                        const control2Y = startY + (endY - startY) * 0.65
                            + normalY * curveOffset
                        ctx.beginPath()
                        ctx.moveTo(startX, startY)
                        ctx.bezierCurveTo(
                            control1X, control1Y, control2X, control2Y, endX, endY)
                        ctx.stroke()
                        if (root.zoom < root.connectionRevealZoom && !highlighted) continue
                        const angle = Math.atan2(endY - control2Y, endX - control2X)
                        const arrowSize = highlighted ? 5 : 4
                        ctx.beginPath()
                        ctx.moveTo(endX, endY)
                        ctx.lineTo(
                            endX - arrowSize * Math.cos(angle - Math.PI / 6),
                            endY - arrowSize * Math.sin(angle - Math.PI / 6))
                        ctx.lineTo(
                            endX - arrowSize * Math.cos(angle + Math.PI / 6),
                            endY - arrowSize * Math.sin(angle + Math.PI / 6))
                        ctx.closePath()
                        ctx.fillStyle = ctx.strokeStyle
                        ctx.fill()
                    }
                }
            }
            Item {
                id: graphScene
                objectName: "mapScene"
                x: root.panX
                y: root.panY
                width: root.mapWidth
                height: root.mapHeight
                scale: root.zoom
                transformOrigin: Item.TopLeft
                z: 2

                Repeater {
                    id: nodeRepeater
                    objectName: "mapNodeRepeater"
                    model: root.visibleNodes
                    delegate: Loader {
                        id: skillNodeLoader
                        required property var modelData
                        required property int index
                        property var skillData: modelData
                        property int skillIndex: index
                        x: root.positions[modelData.id]
                            ? root.positions[modelData.id].x : 0
                        y: root.positions[modelData.id]
                            ? root.positions[modelData.id].y : 0
                        width: root.nodeCardWidth
                        height: root.nodeCardHeight
                        asynchronous: root.visibleNodes.length > 200
                        sourceComponent: skillNodeButtonComponent
                        onLoaded: {
                            if (root.pendingFocusNodeId === item.skillData.id) {
                                item.forceActiveFocus()
                                root.pendingFocusNodeId = ""
                            }
                        }
                    }
                }

                Component {
                    id: skillNodeButtonComponent
                    Button {
                        id: skillNode
                        property var skillData: parent.skillData
                        property int skillIndex: parent.skillIndex
                        objectName: "skillNode"
                        anchors.fill: parent
                        Accessible.role: Accessible.Button
                        Accessible.name: root.accessibleSkillName(skillData)
                        Accessible.description: "Activate to highlight this skill and its directly connected prerequisite skills."
                        readonly property bool isSelected: !!root.selected
                            && root.selected.id === skillData.id
                        readonly property string relationLevel:
                            root.relationLevels[skillData.id] || ""
                        readonly property bool searchMatch:
                            root.searchMatchIds.has(skillData.id)
                        opacity: root.hasSearchQuery && !searchMatch ? 0.2
                            : root.selected && !relationLevel ? 0.18 : 1
                        onClicked: {
                            if (root.selected && root.selected.id === skillData.id)
                                root.selected = null
                            else
                                root.selected = skillData
                        }
                        Keys.onLeftPressed: event => {
                            root.focusNode(root.visibleNodes[Math.max(0, skillIndex - 1)].id)
                            event.accepted = true
                        }
                        Keys.onRightPressed: event => {
                            root.focusNode(root.visibleNodes[
                                Math.min(root.visibleNodes.length - 1, skillIndex + 1)].id)
                            event.accepted = true
                        }
                        Keys.onUpPressed: event => {
                            root.focusNode(root.visibleNodes[
                                Math.max(0, skillIndex - root.gridColumns)].id)
                            event.accepted = true
                        }
                        Keys.onDownPressed: event => {
                            root.focusNode(root.visibleNodes[
                                Math.min(root.visibleNodes.length - 1,
                                    skillIndex + root.gridColumns)].id)
                            event.accepted = true
                        }
                        background: Rectangle {
                            radius: height / 2
                            color: skillNode.relationLevel
                                === "selected" ? root.brandPalette.primary
                                : skillNode.relationLevel === "connected"
                                    ? root.brandPalette.controlSurface
                                : skillData.status === "locked"
                                    ? root.brandPalette.controlSurface
                                    : root.statusColors[skillData.status]
                            border.color: skillNode.activeFocus
                                ? root.brandPalette.accent
                                : skillNode.relationLevel === "selected"
                                    ? Theme.overlay(0.18)
                                    : skillNode.relationLevel === "connected"
                                        ? root.brandPalette.outline
                                        : skillData.status === "locked"
                                            ? root.brandPalette.outline
                                            : root.statusColors[skillData.status]
                            border.width: skillNode.activeFocus ? 2 : 1
                        }
                        contentItem: ColumnLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            anchors.topMargin: 5
                            anchors.bottomMargin: 5
                            spacing: 1
                            Label {
                                objectName: "skillNodeTitle"
                                text: skillData.title
                                color: skillNode.relationLevel === "selected"
                                    ? root.brandPalette.onPrimary
                                    : skillNode.relationLevel === "connected"
                                        ? root.brandPalette.foreground
                                    : skillData.status === "locked"
                                        ? root.brandPalette.foreground : root.brandPalette.onPrimary
                                font.pixelSize: 11
                                font.weight: Font.DemiBold
                                maximumLineCount: 2
                                wrapMode: Text.Wrap
                                elide: Text.ElideRight
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                            }
                        }
                    }
                }
            }

            Rectangle {
                objectName: "mapControls"
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: 12
                z: 10
                width: mapControlsLayout.implicitWidth + 8
                height: 44
                radius: Theme.controlRadius
                color: Theme.palette.surface
                border.color: root.brandPalette.outline
                MouseArea {
                    anchors.fill: parent
                    preventStealing: true
                    cursorShape: Qt.ArrowCursor
                }
                RowLayout {
                    id: mapControlsLayout
                    anchors.centerIn: parent
                    spacing: 2
                    ToolButton {
                        objectName: "mapZoomOut"
                        implicitWidth: 36
                        implicitHeight: 36
                        text: "-"
                        font.pixelSize: 24
                        enabled: root.zoom > root.minimumZoom
                        onClicked: root.zoomBy(1 / 1.25)
                        Accessible.name: "Zoom out"
                    }
                    Label {
                        objectName: "mapZoomLevel"
                        text: Math.round(root.zoom * 100) + "%"
                        font.pixelSize: 11
                        Layout.preferredWidth: 40
                        horizontalAlignment: Text.AlignHCenter
                    }
                    ToolButton {
                        objectName: "mapZoomIn"
                        implicitWidth: 36
                        implicitHeight: 36
                        text: "+"
                        font.pixelSize: 24
                        enabled: root.zoom < root.maximumZoom
                        onClicked: root.zoomBy(1.25)
                        Accessible.name: "Zoom in"
                    }
                    ToolButton {
                        objectName: "mapFit"
                        implicitWidth: 44
                        implicitHeight: 36
                        text: "Fit"
                        font.pixelSize: 12
                        onClicked: root.fitGraph()
                        Accessible.name: "Fit Skill Map"
                    }
                    Label {
                        text: "Shift-drag to zoom"
                        color: root.brandPalette.mutedForeground
                        font.pixelSize: 10
                        leftPadding: 6
                        rightPadding: 6
                    }
                }
            }
        }
    }

    Dialog {
        id: lessonDialog
        objectName: "mapLessonDialog"
        modal: true
        title: "Lesson: " + (root.selected ? root.selected.title : "")
        width: Math.min(root.width - 40, 760)
        height: Math.min(root.height - 40, 680)
        anchors.centerIn: Overlay.overlay
        standardButtons: Dialog.Close
        contentItem: LessonScrollView {
            id: sidebarView
            objectName: "mapLessonDialogScroll"
            keyboardScrollEnabled: lessonDialog.visible
            clip: true
            ColumnLayout {
                width: sidebarView.availableWidth
                spacing: 10
                Label {
                    visible: !!root.selected
                    text: root.selected ? "Area: " + root.selected.category : ""
                    color: root.brandPalette.mutedForeground
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                Label {
                    visible: !!root.selected
                    text: root.selected ? "Domains: " + (root.selected.domains || []).join(", ") : ""
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                    color: root.brandPalette.mutedForeground
                }
                Label {
                    visible: !!root.selected
                    text: root.selected ? "Status: " + root.displayStatus(root.selected) : ""
                }
                Label {
                    visible: !!root.selected
                    text: root.selected
                        ? "Learning pack: " + (root.selected.learningPack || "Personal Library")
                            + (root.selected.packArchived
                                ? " (Archived; reviews continue)"
                                : !root.selected.lessonScheduled
                                    ? " (Not scheduled for new lessons; reviews continue)"
                                    : "")
                        : ""
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                Label {
                    visible: !!root.selected
                    text: root.selected ? "Repetitions: " + root.selected.reps : ""
                    color: root.brandPalette.mutedForeground
                }
                Label {
                    visible: !!(root.selected && root.selected.dueInDays != null)
                    text: root.selected && root.selected.dueInDays != null
                        ? (root.selected.dueInDays <= 0
                            ? "Review due now"
                            : "Next review in " + root.selected.dueInDays + " days")
                        : ""
                    color: root.brandPalette.mutedForeground
                }
                Label {
                    visible: !!root.selected && root.selectedDetails.lesson.length > 0
                    text: "Full lesson"
                    font.weight: Font.DemiBold
                    color: root.brandPalette.accent
                    Layout.fillWidth: true
                }
                Repeater {
                    objectName: "mapLessonContentBlocks"
                    model: root.selected ? root.selectedDetails.lesson : []
                    delegate: ContentBlock {
                        required property var modelData
                        block: modelData
                        fontSize: sidebarView.availableWidth < 360 ? 13 : 15
                        Layout.fillWidth: true
                    }
                }
                Label {
                    visible: !!root.selected && root.selectedDetails.lesson.length === 0
                    text: root.selected
                        ? root.selected.definition || root.selected.description
                            || "No lesson content is available for this skill."
                        : ""
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                Label {
                    visible: !!root.selected
                    text: "Prerequisites"
                    font.weight: Font.DemiBold
                }
                Label {
                    objectName: "mapPrerequisiteList"
                    text: root.selected ? root.prerequisiteTitles(root.selected).join("\n") : ""
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                Label {
                    visible: !!root.selected && (root.selected.sources || []).length > 0
                    text: "Source references"
                    font.weight: Font.DemiBold
                }
                Repeater {
                    model: root.selected ? root.selected.sources || [] : []
                    delegate: Label {
                        required property string modelData
                        text: modelData
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }
                }
                Label { text: "Explain, connect, test"; font.weight: Font.DemiBold }
                Label {
                    text: "Before rereading: explain the mechanism in your own words. Give an example and a counterexample. Compare a connected concept: what structure is shared, and where does the analogy fail? Try an unfamiliar application, then check your answer and record the error."
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                TextArea {
                    id: reflectionNotes
                    objectName: "mapReflectionNotes"
                    textFormat: TextEdit.PlainText
                    placeholderText: "Your explanation, comparison, application and next check"
                    placeholderTextColor: root.brandPalette.mutedForeground
                    wrapMode: TextEdit.Wrap
                    Layout.fillWidth: true
                    Layout.preferredHeight: 140
                    Accessible.name: "Concept learning reflection"
                }
                BrandActionButton {
                    objectName: "saveMapReflection"
                    variant: "secondary"
                    text: "Save reflection"
                    onClicked: {
                        if (!root.selected) return
                        const result = backend.saveLearningReflection(
                            root.selected.id, reflectionNotes.text)
                        root.reflectionMessage = result.error || result.message
                    }
                }
                Label {
                    text: root.reflectionMessage
                    visible: text.length > 0
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
                Label {
                    visible: !!root.selected && (root.selected.cases || []).length > 0
                    text: "Related cases"
                    font.weight: Font.DemiBold
                }
                Repeater {
                    model: root.selected ? root.selected.cases || [] : []
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.fillWidth: true
                        spacing: 2
                        Label {
                            text: modelData.title
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                        Label {
                            text: modelData.archetype
                            color: root.brandPalette.mutedForeground
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                    }
                }
            }
        }
    }
}
