# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name PathFindingInfoFactory
extends BasePathFindingInfoFactory

const jinterfaces_PathFindingInfoFactory = " "
const jclassname_PathFindingInfoFactory = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory"
static var instance = null
static func jget_instance():
    jclinit_PathFindingInfoFactory()
    return instance
static func jset_instance(value):
    jclinit_PathFindingInfoFactory()
    instance = value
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

func jinit_PathFindingInfoFactory_0():
    jclinit_PathFindingInfoFactory()
    super.jinit_BasePathFindingInfoFactory_0()
    self.jfields_PathFindingInfoFactory()
    pass
    return self

func getInstancePathFindingInfo_2(geographicMapInterface, graphArray):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    PreLogUtil.put_3(commonStrings.START, self, commonStrings.GET_INSTANCE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathFindingInfo = PathFindingInfo.new().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactoryBase.new().jinit_PathFindingNodeCostInfoFactoryBase_0(), BasicArrayListS.new().jinit_BasicArrayListS_1(1), BasicArrayListS.new().jinit_BasicArrayListS_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    init_3(geographicMapInterface, pathFindingInfo, graphArray)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathFindingInfo

