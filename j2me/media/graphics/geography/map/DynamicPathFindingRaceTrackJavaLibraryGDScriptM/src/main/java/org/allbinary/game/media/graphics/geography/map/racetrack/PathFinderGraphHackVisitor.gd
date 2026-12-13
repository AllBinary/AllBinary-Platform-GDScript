# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name PathFinderGraphHackVisitor
extends BasePathFinderGraphVisitor

const jinterfaces_PathFinderGraphHackVisitor = " "
const jclassname_PathFinderGraphHackVisitor = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor"
var logUtil = null

func jfields_PathFinderGraphHackVisitor():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PathFinderGraphHackVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight):
    super.jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    self.jfields_PathFinderGraphHackVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func visit_3(graph, startPathFindingNodeList, endPathFindingNodeList):
    fixStart_2(graph, startPathFindingNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fixEnd_2(graph, endPathFindingNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fixOverPassEdges_1(graph)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fixStart_2(graph, startPathFindingNodeList):
    var geographicMapCellPositionFactory = self.geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(startPathFindingNodeList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var startPathFindingNode = startPathFindingNodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
            var column = geographicMapCellPosition.getColumn_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var row = geographicMapCellPosition.getRow_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var nextRow = (((int(row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if tiledLayer.isOnTileLayer_2(column, nextRow):
                var geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt_2(column, nextRow)
                if JThrowable.any_pending and JThrowable.pending != null: return
                graph.removeEdge_2(geographicMapCellPosition, geographicMapCellPositionNeighbor)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fixEnd_2(graph, endPathFindingNodeList):
    var geographicMapCellPositionFactory = self.geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(endPathFindingNodeList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var endPathFindingNode = endPathFindingNodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition
            graph.addVertex_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var column = geographicMapCellPosition.getColumn_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var row = geographicMapCellPosition.getRow_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var nextRow = (((int(row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if tiledLayer.isOnTileLayer_2(column, nextRow):
                var geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt_2(column, nextRow)
                if JThrowable.any_pending and JThrowable.pending != null: return
                graph.addEdge_2(geographicMapCellPosition, geographicMapCellPositionNeighbor)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fixOverPassEdges_1(graph):
    var geographicMapCellPositionFactory = self.geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var raceTrackGeographicMap = self.geographicMapInterface
    var CellPositionArray = raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(J.jlen(CellPositionArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var overPassGeographicMapCellPosition = CellPositionArray[index]
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Fixing Over Pass: ") + J.jstr(overPassGeographicMapCellPosition.getColumn_0()))) + J.jstrs(", "))) + J.jstr(overPassGeographicMapCellPosition.getRow_0())), self, "fixOverPassEdges")
            if JThrowable.any_pending and JThrowable.pending != null: return
            var underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(overPassGeographicMapCellPosition.getColumn_0(), overPassGeographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            var rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2((((int(overPassGeographicMapCellPosition.getColumn_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), overPassGeographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            var leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2((((int(overPassGeographicMapCellPosition.getColumn_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), overPassGeographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            graph.removeEdge_2(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            graph.removeEdge_2(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            graph.addVertex_1(overPassGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            graph.addEdge_2(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            graph.addEdge_2(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fixPath_3(startPathFindingNodeList, endPathFindingNodeList, pathList):
    if true:
        var index = (((int(startPathFindingNodeList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var endPathFindingNode = endPathFindingNodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var startPathFindingNode = startPathFindingNodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if BasicGeographicMapUtil.getInstance_0().isSameCellPosition_2(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition):
                if pathList.remove_1(endPathFindingNode.geographicMapCellPosition):
                    pathList.remove_1(startPathFindingNode.geographicMapCellPosition)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    pathList.addAt_2(0, startPathFindingNode.geographicMapCellPosition)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    removeOverPassEdges_1(pathList)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeOverPassEdges_1(pathList):
    var geographicMapCellPositionFactory = self.geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var raceTrackGeographicMap = self.geographicMapInterface
    var CellPositionArray = raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(J.jlen(CellPositionArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var overPassGeographicMapCellPosition = CellPositionArray[index]
            var underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(overPassGeographicMapCellPosition.getColumn_0(), overPassGeographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            var indexOf = pathList.indexOf_1(overPassGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (indexOf != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                pathList.set_2(indexOf, underPassGeographicMapCellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_1(graphPath):
    if (((graphPath.getEdgeList_0().size_0() > self.edgeMinimum) and (graphPath.getWeight_0() < self.maxPathWeight)) and (graphPath.getWeight_0() > self.minPathWeight)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

