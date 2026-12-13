# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name BasePathFinderGraphVisitor
extends PathFinderGraphVisitorBase

const jinterfaces_BasePathFinderGraphVisitor = " "
const jclassname_BasePathFinderGraphVisitor = "org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor"
var geographicMapInterface = null
var edgeMinimum = 0
var minPathWeight = 0
var maxPathWeight = 0

func jfields_BasePathFinderGraphVisitor():
    return self

func jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight):
    super.jinit_PathFinderGraphVisitorBase_0()
    self.jfields_BasePathFinderGraphVisitor()
    self.geographicMapInterface = geographicMapInterface
    self.edgeMinimum = edgeMinimum
    self.minPathWeight = minPathWeight
    self.maxPathWeight = maxPathWeight
    return self

func visit_3(graph, startPathFindingNodeList, endPathFindingNodeList):
    pass

func fixPath_3(startPathFindingNodeList, endPathFindingNodeList, pathList):
    if true:
        var index = (((int(startPathFindingNodeList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var startPathFindingNode = startPathFindingNodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            pathList.remove_1(startPathFindingNode.geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            pathList.addAt_2(0, startPathFindingNode.geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_1(graphPath):
    if (((graphPath.getEdgeList_0().size_0() > self.edgeMinimum) and (graphPath.getWeight_0() < self.maxPathWeight)) and (graphPath.getWeight_0() > self.minPathWeight)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getInvalidReason_1(graphPath):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (graphPath.getEdgeList_0().size_0() < self.edgeMinimum):
        stringBuffer.append_1((J.jstrs("Ignoring Small: ") + J.jstr(graphPath.getEdgeList_0().size_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (graphPath.getWeight_0() <= self.minPathWeight):
        stringBuffer.append_1((J.jstrs(" Low Weighted Path: ") + J.jstr(graphPath.getWeight_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (graphPath.getWeight_0() >= self.maxPathWeight):
        stringBuffer.append_1((J.jstrs(" To High Weighted Path: ") + J.jstr(graphPath.getWeight_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

