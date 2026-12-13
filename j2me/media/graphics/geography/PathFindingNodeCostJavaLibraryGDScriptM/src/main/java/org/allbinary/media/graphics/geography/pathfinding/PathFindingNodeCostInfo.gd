# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNodeCostInfo
extends JObject

const jinterfaces_PathFindingNodeCostInfo = " Comparable "
const jclassname_PathFindingNodeCostInfo = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo"
var pathFindingNodeCostInfoData = null
var costFromStartP = 0
var costToEndP = 0
var totalCostP = 0

func jfields_PathFindingNodeCostInfo():
    self.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance_0()
    return self

func jinit_PathFindingNodeCostInfo_2(costFromStart, costToGoal):
    super.jinit_JObject_0()
    self.jfields_PathFindingNodeCostInfo()
    self.costFromStartP = costFromStart
    self.costToEndP = costToGoal
    setCalculatedTotalCost_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setCostToEnd_1(costToEnd):
    self.costToEndP = costToEnd

func setTotalCost_1(totalCost):
    self.totalCostP = totalCost

func setCalculatedTotalCost_0():
    self.totalCostP = (self.costFromStartP + self.costToEndP)
    if (self.totalCostP > self.pathFindingNodeCostInfoData.MAX_NODE_COST):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Max Cost Exceeded"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setCostFromStart_1(cost):
    self.costFromStartP = cost

func addCostFromStart_1(cost):
    self.costFromStartP = (self.costFromStartP + cost)

func compareTo_1(pathFindingNodeCostInfo):
    if (self.totalCostP < pathFindingNodeCostInfo.totalCostP):
        return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    elif (self.totalCostP > pathFindingNodeCostInfo.totalCostP):
        return 1
    return 0

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonLabels.getInstance_0().COLON_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("CostFromStart: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(self.costFromStartP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" CostToEnd: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(self.costToEndP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" TotalCost: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(self.totalCostP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

