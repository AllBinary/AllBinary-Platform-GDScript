# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name Waypoint2LogHelper
extends JObject

const jinterfaces_Waypoint2LogHelper = " "
const jclassname_Waypoint2LogHelper = "org.allbinary.game.layer.waypoint.Waypoint2LogHelper"
static var instance = null
static func jget_instance():
    jclinit_Waypoint2LogHelper()
    return instance
static func jset_instance(value):
    jclinit_Waypoint2LogHelper()
    instance = value
    return value

static var jclinitstate_Waypoint2LogHelper = false
static func jclinit_Waypoint2LogHelper():
    if jclinitstate_Waypoint2LogHelper:
        return
    jclinitstate_Waypoint2LogHelper = true
    instance = Waypoint2LogHelper.new().jinit_Waypoint2LogHelper_0()

func jfields_Waypoint2LogHelper():
    return self

func jinit_Waypoint2LogHelper_0():
    jclinit_Waypoint2LogHelper()
    super.jinit_JObject_0()
    self.jfields_Waypoint2LogHelper()
    return self

static func getInstance_0():
    jclinit_Waypoint2LogHelper()
    return Waypoint2LogHelper.instance

func initRange_3(associatedAdvancedRTSGameLayer, closeRange, sensorRange):
    pass

func processPossibleTarget_6(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed):
    pass

func processSetTarget_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance):
    pass

func processPossibleTargetCloser_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance):
    pass

func setTarget_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance):
    pass

func setTargetPath_1(associatedAdvancedRTSGameLayer):
    pass

func setTargetPathIgnoreNewPath_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior2):
    pass

func processWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, targetLayer, size):
    pass

func processWaypointTracked_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior2):
    pass

func processWaypointTrackedVisit_2(associatedAdvancedRTSGameLayer, geographicMapCellPosition):
    pass

func processWaypointTrackedWithoutProgress_2(associatedAdvancedRTSGameLayer, reason):
    pass

func wander_1(associatedAdvancedRTSGameLayer):
    pass

func targetDestroyed_1(associatedAdvancedRTSGameLayer):
    pass

func processTargeting_3(associatedAdvancedRTSGameLayer, dx, dy):
    pass

func processTargetingNonWayPoint_3(associatedAdvancedRTSGameLayer, dx, dy):
    pass

func removeWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason):
    pass

func removeWaypointList_3(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list):
    pass

func removeWaypointClear_1(associatedAdvancedRTSGameLayer):
    pass

func clearTarget_1(associatedAdvancedRTSGameLayer):
    pass

func addWaypointFromUser_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    pass

func targetMovedSoRetarget_1(associatedAdvancedRTSGameLayer):
    pass

