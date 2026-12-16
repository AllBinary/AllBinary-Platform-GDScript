# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointBase
extends JObject

const jinterfaces_WaypointBase = " EventListenerInterface "
const jclassname_WaypointBase = "org.allbinary.game.layer.waypoint.WaypointBase"
var connectedWaypointList_pWaypointBase = null
var sound_pWaypointBase = null
var allBinaryGameLayerManagerP = null
static var NULL_WAYPOINT_BASE = null
static func jget_NULL_WAYPOINT_BASE():
    jclinit_WaypointBase()
    return NULL_WAYPOINT_BASE
static func jset_NULL_WAYPOINT_BASE(value):
    jclinit_WaypointBase()
    NULL_WAYPOINT_BASE = value
    return value

static var jclinitstate_WaypointBase = false
static func jclinit_WaypointBase():
    if jclinitstate_WaypointBase:
        return
    jclinitstate_WaypointBase = true
    NULL_WAYPOINT_BASE = WaypointBase.new().jinit_WaypointBase_1(NoSound.getInstance_0())

func jfields_WaypointBase():
    self.connectedWaypointList_pWaypointBase = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance_0()
    return self

func jinit_WaypointBase_1(sound):
    jclinit_WaypointBase()
    super.jinit_JObject_0()
    self.jfields_WaypointBase()
    self.sound_pWaypointBase = sound
    return self

func getSound_0():
    return self.sound_pWaypointBase

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    self.allBinaryGameLayerManagerP = allBinaryGameLayerManager

func getConnectedWaypointList_0():
    return self.connectedWaypointList_pWaypointBase

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPathFindingInfo_1(geographicMapCellPosition):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getPathsList_3(geographicMapCellPosition, pathFindingInfo, multipassState):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getPathsListRunnable_1(geographicMapCellPosition):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getPathsListFromCacheOnly_1(geographicMapCellPosition):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func visit_1(unitLayer):
    pass

func reset_0():
    pass

func getType_0():
    return 0

