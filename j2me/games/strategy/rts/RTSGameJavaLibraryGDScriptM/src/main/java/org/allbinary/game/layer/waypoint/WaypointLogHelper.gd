# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointLogHelper
extends JObject

const jinterfaces_WaypointLogHelper = " "
const jclassname_WaypointLogHelper = "org.allbinary.game.layer.waypoint.WaypointLogHelper"
static var instance = null
static func jget_instance():
    jclinit_WaypointLogHelper()
    return instance
static func jset_instance(value):
    jclinit_WaypointLogHelper()
    instance = value
    return value

static var jclinitstate_WaypointLogHelper = false
static func jclinit_WaypointLogHelper():
    if jclinitstate_WaypointLogHelper:
        return
    jclinitstate_WaypointLogHelper = true
    instance = WaypointLogHelper.new().jinit_WaypointLogHelper_0()

func jfields_WaypointLogHelper():
    return self

func jinit_WaypointLogHelper_0():
    jclinit_WaypointLogHelper()
    super.jinit_JObject_0()
    self.jfields_WaypointLogHelper()
    return self

static func getInstance_0():
    jclinit_WaypointLogHelper()
    return WaypointLogHelper.instance

func onWaypointEvent_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    pass

func addWaypointFromBuilding_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    pass

func addWaypointFromBuildingList_3(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list):
    pass

func insertWaypoint_4(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName):
    pass

func insertWaypointList_5(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list):
    pass

func setRandomGeographicMapCellHistoryList_2(associatedAdvancedRTSGameLayer, pathsList):
    pass

func moveAwayFromBuilding_1(associatedAdvancedRTSGameLayer):
    pass

func needToMove_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior):
    pass

func setRandomGeographicMapCellHistory_1(associatedAdvancedRTSGameLayer):
    pass

func setCurrentPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition):
    pass

func setNextUnvisitedPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition):
    pass

