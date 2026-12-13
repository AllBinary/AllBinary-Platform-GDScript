# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name PathFindingInfoFactory
extends BasePathFindingInfoFactory

const jinterfaces_PathFindingInfoFactory = " "
const jclassname_PathFindingInfoFactory = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory"
var MAX_DIRECTIONS = 4
var pathFindingInfo = null
var basicGeographicMapGraph = null
var basicGeographicMapPathFinder = null
var pathFinderGraphVisitorFactoryInterface = null
static var instance = null
static func jget_instance():
    return instance
static func jset_instance(value):
    instance = value
    return value

func jfields_PathFindingInfoFactory():
    return self

static func getInstance_0():
    return PathFindingInfoFactory.instance

static func initMax_1(max):
    PathFindingInfoFactory.instance = PathFindingInfoFactory.new().jinit_PathFindingInfoFactory_2(SimplePathFinderGraphVisitorFactory.new().jinit_SimplePathFinderGraphVisitorFactory_3(1, 1, Integer.MAX_VALUE), max)
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_PathFindingInfoFactory_2(pathFinderGraphVisitorFactoryInterface, max):
    super.jinit_BasePathFindingInfoFactory_0()
    self.jfields_PathFindingInfoFactory()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    PreLogUtil.put_3("Using Dynamic Path Finding", self, commonStrings.GET_INSTANCE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicGeographicMapPathFinder = BasicGeographicMapPathFinder.new().jinit_BasicGeographicMapPathFinder_1(max)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.pathFindingInfo = PathFindingInfo.new().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactory.new().jinit_PathFindingNodeCostInfoFactory_1(max), BasicArrayListS.new().jinit_BasicArrayListS_1(1), BasicArrayListS.new().jinit_BasicArrayListS_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicGeographicMapGraph = BasicGeographicMapGraph.new().jinit_BasicGeographicMapGraph_1(self.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface
    return self

func getInstancePathFindingInfo_2(geographicMapInterface, mapArray):
    var pathFindingInfo = PathFindingInfo.new().jinit_PathFindingInfo_3(self.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS.new().jinit_BasicArrayListS_1(1), BasicArrayListS.new().jinit_BasicArrayListS_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    init_3(geographicMapInterface, pathFindingInfo, mapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.basicGeographicMapPathFinder.init_3(geographicMapInterface, self.basicGeographicMapGraph, self.pathFinderGraphVisitorFactoryInterface.getInstance_1(geographicMapInterface))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathFindingInfo.setPathFinder_1(self.basicGeographicMapPathFinder)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathFindingInfo

func init_3(geographicMapInterface, pathFindingInfo, mapArray):
    super.init_3(geographicMapInterface, pathFindingInfo, mapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return
    buildPathFindingNodes_3(geographicMapInterface, pathFindingInfo, mapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildPathFindingNodesForCellPosition_4(geographicMapInterface, pathFindingInfo, mapArray, cellPosition):
    var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cellTypeId = mapArray[cellPosition.getRow_0()][cellPosition.getColumn_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCellType = GeographicMapCellTypeFactory.getInstance_0().get_1(geographicMapInterface.getCellTypeFromMapCellTypeInt_1(cellTypeId))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var raceTrackGeographicMapCellType = geographicMapCellType
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basicGeographicMapUtil = BasicGeographicMapUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var row = 0
    var column = 0
    var goingToGeographicMapCellPosition = null
    var costFromStart = 0
    var costToEnd = 0
    if true:
        var index = 0
        while (index < self.MAX_DIRECTIONS):
            row = basicGeographicMapUtil.getBorderingRow_2(index, cellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            column = basicGeographicMapUtil.getBorderingColumn_2(index, cellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if ((((row < allBinaryTiledLayer.getRows_0()) and (column < allBinaryTiledLayer.getColumns_0())) and (row >= 0)) and (column >= 0)):
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(column, row)
                if JThrowable.any_pending and JThrowable.pending != null: return
                costFromStart = raceTrackGeographicMapCellType.getTravelCost_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                costToEnd = costFromStart
                pathFindingNodeCostInfoFactoryInterface.create_5(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildPathFindingNodes_3(geographicMapInterface, pathFindingInfo, mapArray):
    var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var totalColumns = allBinaryTiledLayer.getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var totalRows = allBinaryTiledLayer.getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var column = 0
        while (column < totalColumns):
            if true:
                var row = 0
                while (row < totalRows):
                    buildPathFindingNodesForCellPosition_4(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt_2(column, row))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            column = J.jint(column + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

