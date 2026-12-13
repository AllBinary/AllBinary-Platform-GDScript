# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name WaypointBehaviorBase
extends JObject

const jinterfaces_WaypointBehaviorBase = " TickableInterface "
const jclassname_WaypointBehaviorBase = "org.allbinary.game.layer.WaypointBehaviorBase"
var ownedWaypointList = null
var waypointOverridesAttacking = true
var waypoint = null
var steeringVisitorList = null

func jfields_WaypointBehaviorBase():
    self.waypoint = WaypointBase.NULL_WAYPOINT_BASE
    self.steeringVisitorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_WaypointBehaviorBase_0():
    super.jinit_JObject_0()
    self.jfields_WaypointBehaviorBase()
    self.ownedWaypointList = BasicArrayListS.new().jinit_BasicArrayListS_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return getClass_0().getName_0()

func isRunning_0():
    return false

func processTick_1(allBinaryLayerManager):
    pass

func getOwnedWaypointList_0():
    return self.ownedWaypointList

func getWaypoint_0():
    return self.waypoint

func setWaypoint_1(waypoint):
    self.waypoint = waypoint

func getSteeringVisitorList_0():
    return self.steeringVisitorList

func getMovementLogicAsString_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func isWaypointListEmptyOrOnlyTargets_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func isInSensorRange_2(layerInterface, targetDistance):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func getCurrentTargetLayerInterface_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getCurrentTargetingStateString_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func isTrackingWaypoint_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func getCurrentPathGeographicMapCellPosition_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getCurrentGeographicMapCellHistory_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func isWaypointOverridesAttacking_0():
    return self.waypointOverridesAttacking

func getNextUnvisitedPathGeographicMapCellPosition_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func needToMove_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func setWaypointPathsList_1(waypointPathsList):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getWaypointPathsList_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func setTarget_1(layerInterface):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func setTargetWithDistance_2(layerInterface, anotherTargetDistance):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func clearTarget_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func updatePathOnTargetMove_1(reason):
    pass

