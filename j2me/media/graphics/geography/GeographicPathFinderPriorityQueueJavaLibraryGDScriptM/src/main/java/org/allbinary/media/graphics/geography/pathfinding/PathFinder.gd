# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFinder
extends GeographicPathFinderBase

const jinterfaces_PathFinder = " "
const jclassname_PathFinder = "org.allbinary.media.graphics.geography.pathfinding.PathFinder"
var logUtil = null
var basicArrayListUtil = null
var mathUtil = null
var openPriorityQueue = null
var closedSet = null
var geographicMapInterface = null
var costArray = null

func jfields_PathFinder():
    self.logUtil = LogUtil.getInstance_0()
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    self.mathUtil = MathUtil.getInstance_0()
    self.openPriorityQueue = ABPriorityQueue.new().jinit_ABPriorityQueue_0()
    self.closedSet = ABHashSet.new().jinit_ABHashSet_0()
    self.geographicMapInterface = NullUtil.getInstance_0().NULL_OBJECT
    self.costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
    return self

func jinit_PathFinder_0():
    super.jinit_GeographicPathFinderBase_0()
    self.jfields_PathFinder()
    return self

func init_1(geographicMapInterface):
    self.geographicMapInterface = geographicMapInterface
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.costArray = J.jnewarray2(tiledLayer.getColumns_0(), tiledLayer.getRows_0(), null)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var node = null
    var sizeX = J.jlen(self.costArray)
    var sizeY = J.jlen(self.costArray[0])
    if true:
        var column = 0
        while (column < sizeX):
            if true:
                var row = 0
                while (row < sizeY):
                    var geographicMapCellType = geographicMapInterface.getCellTypeAt_1(basicGeographicMapCellPositionFactory.getAt_2(column, row))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var raceTrackGeographicMapCellType = geographicMapCellType
                    node = PathFindingNodeCost.new().jinit_PathFindingNodeCost_3(NullUtil.getInstance_0().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt_2(column, row), PathFindingNodeCostInfo.new().jinit_PathFindingNodeCostInfo_2(J.jd2l(raceTrackGeographicMapCellType.getTravelCost_0()), J.jd2l((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.costArray[column][row] = node
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            column = J.jint(column + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func searchTotalPath_3(startPathFindingNodeList, endPathFindingNodeList, totalPaths):
    while true:
        var jreturnN69105 = search_2(startPathFindingNodeList.get_1(0), endPathFindingNodeList.get_1(0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69105
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "search", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.basicArrayListUtil.getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func searchTotalPathN_4(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState):
    if (multipassState.step == 0):
        multipassState.step = J.jint(multipassState.step + 1)
    elif (multipassState.step == 1):
        searchStart_3(startPathFindingNodeList.get_1(0), endPathFindingNodeList.get_1(0), multipassState)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif (multipassState.step == 2):
        return searchN_3(startPathFindingNodeList.get_1(0), endPathFindingNodeList.get_1(0), multipassState)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.basicArrayListUtil.getImmutableInstance_0()

func search_2(startPathFindingNode, endPathFindingNode):
    var list = findPath_2(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathList.add_1(list)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathList

func searchStart_3(startPathFindingNode, endPathFindingNode, multipassState):
    findPathStart_3(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
    if JThrowable.any_pending and JThrowable.pending != null: return

func searchN_3(startPathFindingNode, endPathFindingNode, multipassState):
    var list = findPathEnd_3(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (list == null):
        return self.basicArrayListUtil.getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathList.add_1(list)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    multipassState.iteration = 0
    multipassState.step = 0
    return pathList

func findPath_2(start, target):
    self.openPriorityQueue.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.closedSet.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var discoveryCalculation = 0
    var node = null
    var targetColumn = target.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var targetRow = target.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var sizeX = J.jlen(self.costArray)
    var sizeY = J.jlen(self.costArray[0])
    if true:
        var column = 0
        while (column < sizeX):
            if true:
                var row = 0
                while (row < sizeY):
                    discoveryCalculation = (J.jd2l(self.mathUtil.abs_1((((int(column - targetColumn) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + self.mathUtil.abs_1((((int(row - targetRow) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    node = self.costArray[column][row]
                    node.pathFindingNodeCostInfoP.totalCostP = 0
                    node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            column = J.jint(column + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var startNode = self.costArray[start.getColumn_0()][start.getRow_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.openPriorityQueue.add_1(startNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapInterface = self.geographicMapInterface
    var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var targetNode = self.costArray[target.getColumn_0()][target.getRow_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var current = null
    var jdo0 = true
    while jdo0 or (not self.openPriorityQueue.isEmpty_0()):
        jdo0 = false
        current = self.openPriorityQueue.poll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.closedSet.add_1(current)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if current.equals_1(targetNode):
            return extractPath_2(start, current)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var neighbor = null
        var neighborInfo = null
        var calculatedCost = 0
        if true:
            var column = (current.geographicMapCellPosition.getColumn_0() - 1)
            while (column < (current.geographicMapCellPosition.getColumn_0() + 2)):
                if true:
                    var row = (current.geographicMapCellPosition.getRow_0() - 1)
                    var jfor5 = true
                    while true:
                        if jfor5:
                            jfor5 = false
                        else:
                            row = J.jint(row + 1)
                        if not ((row < (current.geographicMapCellPosition.getRow_0() + 2))): break
                        if (((((column > 0) and (row > 0)) and (column < allBinaryTiledLayer.getColumns_0())) and (row < allBinaryTiledLayer.getRows_0())) and geographicMapInterface.isOnMap_1(basicGeographicMapCellPositionFactory.getAt_2(column, row))):
                            neighbor = self.costArray[column][row]
                            if self.closedSet.contains_1(neighbor):
                                continue
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            neighborInfo = neighbor.pathFindingNodeCostInfoP
                            calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP)
                            if ((calculatedCost < neighborInfo.totalCostP) or (not self.openPriorityQueue.contains_1(neighbor))):
                                neighborInfo.totalCostP = calculatedCost
                                neighbor.parent = current
                                if (not self.openPriorityQueue.contains_1(neighbor)):
                                    if geographicMapInterface.isOfFourDirections_2(current.geographicMapCellPosition, neighbor.geographicMapCellPosition):
                                        self.openPriorityQueue.add_1(neighbor)
                                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                column = J.jint(column + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func findPathStart_3(start, target, multipassState):
    self.openPriorityQueue.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.closedSet.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var discoveryCalculation = 0
    var node = null
    var targetColumn = target.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var targetRow = target.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var sizeX = J.jlen(self.costArray)
    var sizeY = J.jlen(self.costArray[0])
    if true:
        var column = 0
        while (column < sizeX):
            if true:
                var row = 0
                while (row < sizeY):
                    discoveryCalculation = (J.jd2l(self.mathUtil.abs_1((((int(column - targetColumn) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + self.mathUtil.abs_1((((int(row - targetRow) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    node = self.costArray[column][row]
                    node.pathFindingNodeCostInfoP.totalCostP = 0
                    node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            column = J.jint(column + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var startNode = self.costArray[start.getColumn_0()][start.getRow_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openPriorityQueue.add_1(startNode)
    if JThrowable.any_pending and JThrowable.pending != null: return
    multipassState.step = J.jint(multipassState.step + 1)

func findPathEnd_3(start, target, multipassState):
    var geographicMapInterface = self.geographicMapInterface
    var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var targetNode = self.costArray[target.getColumn_0()][target.getRow_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var current = null
    var total = 0
    var jdo1 = true
    while jdo1 or (not self.openPriorityQueue.isEmpty_0()):
        jdo1 = false
        current = self.openPriorityQueue.poll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.closedSet.add_1(current)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if current.equals_1(targetNode):
            return extractPath_2(start, current)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var neighbor = null
        var neighborInfo = null
        var calculatedCost = 0
        if true:
            var column = (current.geographicMapCellPosition.getColumn_0() - 1)
            while (column < (current.geographicMapCellPosition.getColumn_0() + 2)):
                if true:
                    var row = (current.geographicMapCellPosition.getRow_0() - 1)
                    var jfor9 = true
                    while true:
                        if jfor9:
                            jfor9 = false
                        else:
                            row = J.jint(row + 1)
                        if not ((row < (current.geographicMapCellPosition.getRow_0() + 2))): break
                        if (((((column > 0) and (row > 0)) and (column < allBinaryTiledLayer.getColumns_0())) and (row < allBinaryTiledLayer.getRows_0())) and geographicMapInterface.isOnMap_1(basicGeographicMapCellPositionFactory.getAt_2(column, row))):
                            neighbor = self.costArray[column][row]
                            if self.closedSet.contains_1(neighbor):
                                continue
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            neighborInfo = neighbor.pathFindingNodeCostInfoP
                            calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP)
                            if ((calculatedCost < neighborInfo.totalCostP) or (not self.openPriorityQueue.contains_1(neighbor))):
                                neighborInfo.totalCostP = calculatedCost
                                neighbor.parent = current
                                if (not self.openPriorityQueue.contains_1(neighbor)):
                                    if geographicMapInterface.isOfFourDirections_2(current.geographicMapCellPosition, neighbor.geographicMapCellPosition):
                                        self.openPriorityQueue.add_1(neighbor)
                                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                column = J.jint(column + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        total = J.jint(total + 1)
        if (total > 10):
            return self.basicArrayListUtil.getImmutableInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func extractPath_2(start, current):
    var path = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while not J.jsame(current.parent, NullUtil.getInstance_0().NULL_OBJECT):
        path.add_1(current.geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        current = current.parent
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    path.add_1(start)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.basicArrayListUtil.reverse_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return path

