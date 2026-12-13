# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name PathFindingInfoFactory
extends BasePathFindingInfoFactory

const jinterfaces_PathFindingInfoFactory = " "
const jclassname_PathFindingInfoFactory = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory"
var pathFindingInfo = null
var pathFinder = null
static var instance = null
static func jget_instance():
    jclinit_PathFindingInfoFactory()
    return instance
static func jset_instance(value):
    jclinit_PathFindingInfoFactory()
    instance = value
    return value
static var MAX = 32768
static func jget_MAX():
    jclinit_PathFindingInfoFactory()
    return MAX
static func jset_MAX(value):
    jclinit_PathFindingInfoFactory()
    MAX = value
    return value

static var jclinitstate_PathFindingInfoFactory = false
static func jclinit_PathFindingInfoFactory():
    if jclinitstate_PathFindingInfoFactory:
        return
    jclinitstate_PathFindingInfoFactory = true
    instance = PathFindingInfoFactory.new().jinit_PathFindingInfoFactory_0()

func jfields_PathFindingInfoFactory():
    return self

static func getInstance_0():
    jclinit_PathFindingInfoFactory()
    return PathFindingInfoFactory.instance

static func initMax_1(max):
    jclinit_PathFindingInfoFactory()
    PathFindingInfoFactory.MAX = max

func jinit_PathFindingInfoFactory_0():
    jclinit_PathFindingInfoFactory()
    super.jinit_BasePathFindingInfoFactory_0()
    self.jfields_PathFindingInfoFactory()
    self.pathFindingInfo = PathFindingInfo.new().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactory.new().jinit_PathFindingNodeCostInfoFactory_1(PathFindingInfoFactory.MAX), BasicArrayListS.new().jinit_BasicArrayListS_1(1), BasicArrayListS.new().jinit_BasicArrayListS_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.pathFinder = PathFinder.new().jinit_PathFinder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstancePathFindingInfo_2(geographicMapInterface, mapArray):
    var pathFindingInfo = PathFindingInfo.new().jinit_PathFindingInfo_3(self.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS.new().jinit_BasicArrayListS_1(1), BasicArrayListS.new().jinit_BasicArrayListS_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    init_3(geographicMapInterface, pathFindingInfo, mapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.pathFinder.init_1(geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathFindingInfo.setPathFinder_1(self.pathFinder)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathFindingInfo

func init_3(geographicMapInterface, pathFindingInfo, mapArray):
    super.init_3(geographicMapInterface, pathFindingInfo, mapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return
    buildPathFindingNodes_3(geographicMapInterface, pathFindingInfo, mapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildPathFindingNodesForCellPosition_4(geographicMapInterface, pathFindingInfo, mapArray, cellPosition):
    pass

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

