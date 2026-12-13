# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNodeCost
extends PathFindingNode

const jinterfaces_PathFindingNodeCost = " Comparable "
const jclassname_PathFindingNodeCost = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost"
var commonSeps = null
var pathFindingNodeCostInfoP = null
static var NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = null
static func jget_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY():
    jclinit_PathFindingNodeCost()
    return NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
static func jset_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(value):
    jclinit_PathFindingNodeCost()
    NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = value
    return value

static var jclinitstate_PathFindingNodeCost = false
static func jclinit_PathFindingNodeCost():
    if jclinitstate_PathFindingNodeCost:
        return
    jclinitstate_PathFindingNodeCost = true
    NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = J.jnewarray2(0, 0, null)

func jfields_PathFindingNodeCost():
    self.commonSeps = CommonSeps.getInstance_0()
    return self

func jinit_PathFindingNodeCost_3(parent, geographicMapCellPosition, pathFindingNodeCostInfo):
    jclinit_PathFindingNodeCost()
    super.jinit_PathFindingNode_2(parent, geographicMapCellPosition)
    self.jfields_PathFindingNodeCost()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.pathFindingNodeCostInfoP = pathFindingNodeCostInfo
    if (self.geographicMapCellPosition == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No GeographicMapCellPosition"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (getPathFindingNodeCostInfo_0() == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No PathFindingNodeCostInfo"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPathFindingNodeCostInfo_0():
    return self.pathFindingNodeCostInfoP

func setPathFindingNodeCostInfo_1(pathFindingNodeCostInfo):
    self.pathFindingNodeCostInfoP = pathFindingNodeCostInfo

func compareTo_1(pathFindingNodeCost):
    return self.pathFindingNodeCostInfoP.compareTo_1(pathFindingNodeCost.pathFindingNodeCostInfoP)

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonLabels.getInstance_0().COLON_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getPathFindingNodeCostInfo_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Path: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(self.geographicMapCellPosition))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathFindingNode = self.parent
    while (pathFindingNode != null):
        stringBuffer.append_1(J.d_toString_0(pathFindingNode.geographicMapCellPosition))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.commonSeps.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        pathFindingNode = pathFindingNode.parent
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

