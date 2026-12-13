# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNodeCostInfoFactory
extends PathFindingNodeCostInfoFactoryBase

const jinterfaces_PathFindingNodeCostInfoFactory = " "
const jclassname_PathFindingNodeCostInfoFactory = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory"
var pathFindingNodeCostInfoAdjacencyList = null

func jfields_PathFindingNodeCostInfoFactory():
    return self

func jinit_PathFindingNodeCostInfoFactory_1(max):
    super.jinit_PathFindingNodeCostInfoFactoryBase_0()
    self.jfields_PathFindingNodeCostInfoFactory()
    self.pathFindingNodeCostInfoAdjacencyList = J.jnewarray2(max, max, null)
    return self

func create_5(geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd):
    getInstance_4(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInstance_4(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd):
    var pathFindingNodeCostInfo = getInstance_2(goingToGeographicMapCellPosition, geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (pathFindingNodeCostInfo == null):
        pathFindingNodeCostInfo = PathFindingNodeCostInfo.new().jinit_PathFindingNodeCostInfo_2(costFromStart, costToEnd)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        pathFindingNodeCostInfo.setCalculatedTotalCost_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId_0()][goingToGeographicMapCellPosition.getId_0()] = pathFindingNodeCostInfo
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        pathFindingNodeCostInfo.setCostFromStart_1(costFromStart)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        pathFindingNodeCostInfo.setCostToEnd_1(costToEnd)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        pathFindingNodeCostInfo.setCalculatedTotalCost_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathFindingNodeCostInfo

func getInstance_2(goingToFromGeographicMapCellPosition, geographicMapCellPosition):
    return self.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId_0()][goingToFromGeographicMapCellPosition.getId_0()]

func getTotalCost_3(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition):
    return getInstance_2(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP

