# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name Waypoint
extends WaypointBase

const jinterfaces_Waypoint = " BuildingEventListenerInterface "
const jclassname_Waypoint = "org.allbinary.game.layer.waypoint.Waypoint"
var logUtil = null
var basicArrayListUtil = null
var ownerLayer = null
var endList_pWaypoint = null
var paths_pWaypoint = null

func jfields_Waypoint():
    self.logUtil = LogUtil.getInstance_0()
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    self.endList_pWaypoint = self.basicArrayListUtil.getImmutableInstance_0()
    self.paths_pWaypoint = self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY
    return self

func jinit_Waypoint_2(ownerLayer, sound):
    super.jinit_WaypointBase_1(sound)
    self.jfields_Waypoint()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ownerLayer = ownerLayer
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.paths_pWaypoint, self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.endList_pWaypoint = self.ownerLayer.getEndGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paths_pWaypoint = J.jnewarray2(tiledLayer.getColumns_0(), tiledLayer.getRows_0(), null)
    if JThrowable.any_pending and JThrowable.pending != null: return
    clearPaths_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func releaseCachedPaths_0():
    if true:
        var columnIndex = J.jlen(self.paths_pWaypoint)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            columnIndex = J.jint(columnIndex - 1)
            var jtemp3 = columnIndex
            if not ((jtemp3 >= 0)): break
            if true:
                var rowIndex = J.jlen(self.paths_pWaypoint)
                var jfor1 = true
                while true:
                    if jfor1:
                        jfor1 = false
                    else:
                        pass
                    rowIndex = J.jint(rowIndex - 1)
                    var jtemp2 = rowIndex
                    if not ((jtemp2 >= 0)): break
                    var pathsList = self.paths_pWaypoint[columnIndex][rowIndex]
                    if not J.jsame(pathsList, self.basicArrayListUtil.getImmutableInstance_0()):
                        BasicGeographicMapExtractedPathsCacheFactory.getInstance_0().release_1(pathsList)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPathsListFromCacheOnly_1(geographicMapCellPosition):
    return self.paths_pWaypoint[geographicMapCellPosition.getColumn_0()][geographicMapCellPosition.getRow_0()]

func getPathsListRunnable_1(geographicMapCellPosition):
    var pathsList = self.paths_pWaypoint[geographicMapCellPosition.getColumn_0()][geographicMapCellPosition.getRow_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(pathsList, self.basicArrayListUtil.getImmutableInstance_0()):
        pathsList = createPaths_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.paths_pWaypoint[geographicMapCellPosition.getColumn_0()][geographicMapCellPosition.getRow_0()] = pathsList
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathsList

func getEndGeographicMapCellPosition_1(startGeographicMapCellPosition):
    var endGeographicMapCellPosition = self.basicArrayListUtil.getRandom_1(self.endList_pWaypoint)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
        if true:
            var index = (((int(self.endList_pWaypoint.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                endGeographicMapCellPosition = self.endList_pWaypoint.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if not J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
                    break
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return endGeographicMapCellPosition

func createPaths_1(startGeographicMapCellPosition):
    if (self.endList_pWaypoint.size_0() == 0):
        return self.basicArrayListUtil.getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var endGeographicMapCellPosition = getEndGeographicMapCellPosition_1(startGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (endGeographicMapCellPosition == null):
        return self.basicArrayListUtil.getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(startGeographicMapCellPosition, endGeographicMapCellPosition):
        if self.ownerLayer.shouldHandleStartSameAsEnd_0():
            return self.basicArrayListUtil.getImmutableInstance_0()
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Start should not be End: ") + J.jstr(self.endList_pWaypoint.size_0()))))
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
    clearPaths_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func clearPaths_0():
    if true:
        var columnIndex = J.jlen(self.paths_pWaypoint)
        var jfor3 = true
        while true:
            if jfor3:
                jfor3 = false
            else:
                pass
            columnIndex = J.jint(columnIndex - 1)
            var jtemp8 = columnIndex
            if not ((jtemp8 >= 0)): break
            if true:
                var rowIndex = J.jlen(self.paths_pWaypoint)
                var jfor4 = true
                while true:
                    if jfor4:
                        jfor4 = false
                    else:
                        pass
                    rowIndex = J.jint(rowIndex - 1)
                    var jtemp7 = rowIndex
                    if not ((jtemp7 >= 0)): break
                    self.paths_pWaypoint[columnIndex][rowIndex] = self.basicArrayListUtil.getImmutableInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func reset_0():
    getConnectedWaypointList_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    releaseCachedPaths_0()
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

