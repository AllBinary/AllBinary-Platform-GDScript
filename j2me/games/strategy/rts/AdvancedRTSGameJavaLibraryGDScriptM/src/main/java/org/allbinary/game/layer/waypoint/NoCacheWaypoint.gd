# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name NoCacheWaypoint
extends WaypointBase

const jinterfaces_NoCacheWaypoint = " BuildingEventListenerInterface "
const jclassname_NoCacheWaypoint = "org.allbinary.game.layer.waypoint.NoCacheWaypoint"
var ownerLayer = null

func jfields_NoCacheWaypoint():
    return self

func jinit_NoCacheWaypoint_2(ownerLayer, sound):
    super.jinit_WaypointBase_1(sound)
    self.jfields_NoCacheWaypoint()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ownerLayer = ownerLayer
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return

func releaseCachedPaths_0():
    pass

func getPathsListFromCacheOnly_1(geographicMapCellPosition):
    return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()

func getPathsListRunnable_1(geographicMapCellPosition):
    return createPaths_1(geographicMapCellPosition)

func getEndGeographicMapCellPosition_1(startGeographicMapCellPosition):
    var endList = self.ownerLayer.getEndGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var endGeographicMapCellPosition = BasicArrayListUtil.getInstance_0().getRandom_1(endList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
        if true:
            var index = (((int(endList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                endGeographicMapCellPosition = endList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if not J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
                    break
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return endGeographicMapCellPosition

func createPaths_1(startGeographicMapCellPosition):
    var endGeographicMapCellPosition = getEndGeographicMapCellPosition_1(startGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (endGeographicMapCellPosition == null):
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
        if self.ownerLayer.shouldHandleStartSameAsEnd_0():
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Start should not be End: ") + J.jstr(endGeographicMapCellPosition))))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var raceTrackGeographicMap = geographicMapInterface
    var raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var customMapGenerator = raceTrackGeographicMap.getCustomMapGenerator_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    customMapGenerator.copyMapIntoCustomMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var customMapArray = customMapGenerator.getCustomMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    customMapArray[startGeographicMapCellPosition.getRow_0()][startGeographicMapCellPosition.getColumn_0()] = raceTrackGeographicMapCellTypeFactory.getStartType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    customMapArray[endGeographicMapCellPosition.getRow_0()][endGeographicMapCellPosition.getColumn_0()] = raceTrackGeographicMapCellTypeFactory.getEndType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathFindingInfo = PathFindingInfoFactory.getInstance_0().getInstancePathFindingInfo_2(raceTrackGeographicMap, customMapArray)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var list = PathGenerator.getInstance_0().getInstanceNoCache_3(geographicMapInterface, pathFindingInfo, 2)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (list.size_0() < 1):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Path may have been cleared by clearing caching"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return list

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onBuildingEvent_1(event):
    pass

func reset_0():
    getConnectedWaypointList_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func visit_1(unitLayer):
    if not J.jsame(unitLayer.getGroupInterface_0()[0], self.ownerLayer.getGroupInterface_0()[0]):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = getConnectedWaypointList_0().size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var unitWaypointBehavior = unitLayer.getWaypointBehavior_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while (getConnectedWaypointList_0().size_0() > 0):
            var rtsLayer = getConnectedWaypointList_0().get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if rtsLayer.isDestroyed_0():
                getConnectedWaypointList_0().remove_1(rtsLayer)
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                unitLayer.handleCost_1(self.ownerLayer)
                if JThrowable.any_pending and JThrowable.pending != null: return
                unitWaypointBehavior.insertWaypoint_2(0, rtsLayer)
                if JThrowable.any_pending and JThrowable.pending != null: return
                break
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

