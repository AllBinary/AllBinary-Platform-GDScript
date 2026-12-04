# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name MultipassNoCacheWaypoint
extends WaypointBase

const jinterfaces_MultipassNoCacheWaypoint = " BuildingEventListenerInterface "
const jclassname_MultipassNoCacheWaypoint = "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint"
var logUtil = null
var ownerLayer = null

func jfields_MultipassNoCacheWaypoint():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MultipassNoCacheWaypoint_2(ownerLayer, sound):
    super.jinit_WaypointBase_1(sound)
    self.jfields_MultipassNoCacheWaypoint()
    if JThrowable.pending != null: return self
    self.ownerLayer = ownerLayer
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.pending != null: return

func releaseCachedPaths_0():
    pass

func getPathFindingInfo_1(geographicMapCellPosition):
    var startGeographicMapCellPosition = geographicMapCellPosition
    var endGeographicMapCellPosition = getEndGeographicMapCellPosition_1(startGeographicMapCellPosition)
    if JThrowable.pending != null: return J.jnil()
    if (endGeographicMapCellPosition == null):
        return PathFindingInfo.jget_NULL_PATH_FINDING_INFO()
    if J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
        if self.ownerLayer.shouldHandleStartSameAsEnd_0():
            return PathFindingInfo.jget_NULL_PATH_FINDING_INFO()
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Start should not be End: ") + J.jstr(endGeographicMapCellPosition))))
            return J.jnil()
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.pending != null: return J.jnil()
    var raceTrackGeographicMap = geographicMapInterface
    var raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
    if JThrowable.pending != null: return J.jnil()
    var customMapGenerator = raceTrackGeographicMap.getCustomMapGenerator_0()
    if JThrowable.pending != null: return J.jnil()
    customMapGenerator.copyMapIntoCustomMap_0()
    if JThrowable.pending != null: return J.jnil()
    var customMapArray = customMapGenerator.getCustomMapArray_0()
    if JThrowable.pending != null: return J.jnil()
    customMapArray[startGeographicMapCellPosition.getRow_0()][startGeographicMapCellPosition.getColumn_0()] = raceTrackGeographicMapCellTypeFactory.getStartType_0()
    if JThrowable.pending != null: return J.jnil()
    customMapArray[endGeographicMapCellPosition.getRow_0()][endGeographicMapCellPosition.getColumn_0()] = raceTrackGeographicMapCellTypeFactory.getEndType_0()
    if JThrowable.pending != null: return J.jnil()
    var pathFindingInfo = PathFindingInfoFactory.getInstance_0().getInstancePathFindingInfo_2(raceTrackGeographicMap, customMapArray)
    if JThrowable.pending != null: return J.jnil()
    return pathFindingInfo

func getPathsList_3(geographicMapCellPosition, pathFindingInfo, multipassState):
    while true:
        if (pathFindingInfo == null):
            self.logUtil.putF_3((J.jstrs("pathFindingInfo: ") + J.jstr(pathFindingInfo)), self, "getPathsList")
            if JThrowable.pending != null: break
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        if JThrowable.pending != null: break
        var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.pending != null: break
        var list = PathGenerator.getInstance_0().createN_4(geographicMapInterface, pathFindingInfo, 2, multipassState)
        if JThrowable.pending != null: break
        if ((list != null) and not J.jsame(list, BasicArrayListUtil.getInstance_0().getImmutableInstance_0())):
            if (list.size_0() < 1):
                JThrowable.jraise(Exception.new().jinit_Exception_1("Path may have been cleared by clearing caching"))
                break
            if JThrowable.pending != null: break
            return list
        if JThrowable.pending != null: break
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        break
    if JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.pending != null: return J.jnil()
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "getPathsList", e)
        if JThrowable.pending != null: return J.jnil()
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.pending != null: return J.jnil()

func getEndGeographicMapCellPosition_1(startGeographicMapCellPosition):
    var endList = self.ownerLayer.getEndGeographicMapCellPositionList_0()
    if JThrowable.pending != null: return J.jnil()
    var endGeographicMapCellPosition = BasicArrayListUtil.getInstance_0().getRandom_1(endList)
    if JThrowable.pending != null: return J.jnil()
    if J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
        if true:
            var index = J.jint(endList.size_0() - 1)
            while (index >= 0):
                endGeographicMapCellPosition = endList.get_1(index)
                if JThrowable.pending != null: return J.jnil()
                if not J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
                    break
                index = J.jint(index - 1)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    return endGeographicMapCellPosition

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.pending != null: return

func onBuildingEvent_1(event):
    pass

func reset_0():
    getConnectedWaypointList_0().clear_0()
    if JThrowable.pending != null: return

func visit_1(unitLayer):
    if not J.jsame(unitLayer.getGroupInterface_0()[0], self.ownerLayer.getGroupInterface_0()[0]):
        return
    if JThrowable.pending != null: return
    var size = getConnectedWaypointList_0().size_0()
    if JThrowable.pending != null: return
    if (size > 0):
        var unitWaypointBehavior = unitLayer.getWaypointBehavior_0()
        if JThrowable.pending != null: return
        while (getConnectedWaypointList_0().size_0() > 0):
            var rtsLayer = getConnectedWaypointList_0().get_1(0)
            if JThrowable.pending != null: return
            if rtsLayer.isDestroyed_0():
                getConnectedWaypointList_0().remove_1(rtsLayer)
                if JThrowable.pending != null: return
            else:
                unitLayer.handleCost_1(self.ownerLayer)
                if JThrowable.pending != null: return
                unitWaypointBehavior.insertWaypoint_2(0, rtsLayer)
                if JThrowable.pending != null: return
                break
            if JThrowable.pending != null: return
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

