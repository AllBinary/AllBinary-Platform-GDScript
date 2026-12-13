# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name PathFindingNodeCostInfoFactory
extends PathFindingNodeCostInfoFactoryBase

const jinterfaces_PathFindingNodeCostInfoFactory = " "
const jclassname_PathFindingNodeCostInfoFactory = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory"

func jfields_PathFindingNodeCostInfoFactory():
    return self

func jinit_PathFindingNodeCostInfoFactory_1(max):
    super.jinit_PathFindingNodeCostInfoFactoryBase_0()
    self.jfields_PathFindingNodeCostInfoFactory()
    pass
    return self

func create_5(geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd):
    pass

func getTotalCost_3(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition):
    var geographicMapCellType = geographicMapInterface.getCellTypeAt_1(comingFromGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var geographicMapCellType2 = geographicMapInterface.getCellTypeAt_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var raceTrackGeographicMapCellType = geographicMapCellType
    var raceTrackGeographicMapCellType2 = geographicMapCellType2
    return (J.jd2l(raceTrackGeographicMapCellType.getTravelCost_0()) + raceTrackGeographicMapCellType2.getTravelCost_0())

