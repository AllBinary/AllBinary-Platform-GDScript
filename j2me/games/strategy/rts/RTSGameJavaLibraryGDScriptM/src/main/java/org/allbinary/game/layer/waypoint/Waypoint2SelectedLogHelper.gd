# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name Waypoint2SelectedLogHelper
extends Waypoint2LogHelper

const jinterfaces_Waypoint2SelectedLogHelper = " "
const jclassname_Waypoint2SelectedLogHelper = "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper"
var logUtil = null
var commonSeps_pWaypoint2SelectedLogHelper = null
var positionStrings_pWaypoint2SelectedLogHelper = null
var stringUtil_pWaypoint2SelectedLogHelper = null
var ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper = " Enemy Possible Target: "
var CLOSE_RANGE_pWaypoint2SelectedLogHelper = "closeRange: "
var SENSOR_RANGE_pWaypoint2SelectedLogHelper = " sensorRange: "
var ONLY_TARGETS_pWaypoint2SelectedLogHelper = " Only Targets: "
var SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper = " isShorterThanCurrentTargetDistance: "
var CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper = " isCurrentTargetDestroyed: "
var CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper = " isCurrentTargetNotAvailable: "
var PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper = "selected: processPossibleTarget1"
static var instanceC = null
static func jget_instanceC():
    jclinit_Waypoint2SelectedLogHelper()
    return instanceC
static func jset_instanceC(value):
    jclinit_Waypoint2SelectedLogHelper()
    instanceC = value
    return value

static var jclinitstate_Waypoint2SelectedLogHelper = false
static func jclinit_Waypoint2SelectedLogHelper():
    if jclinitstate_Waypoint2SelectedLogHelper:
        return
    jclinitstate_Waypoint2SelectedLogHelper = true
    instanceC = Waypoint2SelectedLogHelper.new().jinit_Waypoint2SelectedLogHelper_0()

func jfields_Waypoint2SelectedLogHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonSeps_pWaypoint2SelectedLogHelper = CommonSeps.getInstance_0()
    self.positionStrings_pWaypoint2SelectedLogHelper = PositionStrings.getInstance_0()
    self.stringUtil_pWaypoint2SelectedLogHelper = StringUtil.getInstance_0()
    return self

func jinit_Waypoint2SelectedLogHelper_0():
    jclinit_Waypoint2SelectedLogHelper()
    super.jinit_Waypoint2LogHelper_0()
    self.jfields_Waypoint2SelectedLogHelper()
    return self

static func getInstance_0():
    jclinit_Waypoint2SelectedLogHelper()
    return Waypoint2SelectedLogHelper.instanceC

func initRange_3(associatedAdvancedRTSGameLayer, closeRange, sensorRange):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.CLOSE_RANGE_pWaypoint2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(closeRange)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.SENSOR_RANGE_pWaypoint2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(sensorRange)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: initRange")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processPossibleTarget_6(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed):
    if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0() and waypointBehaviorBase.isInSensorRange_2(layerInterface, anotherTargetDistance)):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.ONLY_TARGETS_pWaypoint2SelectedLogHelper)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendboolean_1(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendboolean_1(isShorterThanCurrentTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendboolean_1(isCurrentTargetDestroyed)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendboolean_1(((waypointBehaviorBase.getCurrentTargetLayerInterface_0() == null)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processSetTarget_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" anotherTargetDistance: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processPossibleTarget2")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processPossibleTargetCloser_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" anotherTargetDistance: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processPossibleTarget3")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTarget_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" targeting: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" at: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" instead of: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: setTarget")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTargetPath_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3("Target Destroyed", self, "selected: setTargetPath")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTargetPathIgnoreNewPath_2(associatedAdvancedRTSGameLayer, waypointBehaviorBase):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Set Path To Target: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetLayerInterface_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: setTargetPath")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processWaypoint_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Size: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Waypoint: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(targetLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Target: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" isTrackingWaypoint: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendboolean_1(waypointBehaviorBase.isTrackingWaypoint_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" WaypointOverridesAttacking: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendboolean_1(waypointBehaviorBase.isWaypointOverridesAttacking_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processWaypointTracked_2(associatedAdvancedRTSGameLayer, waypointBehaviorBase):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" currentPathGeographicMapCellPosition: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" nextUnvisitedPathGeographicMapCellPosition: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Tracked: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(waypointBehaviorBase.getCurrentGeographicMapCellHistory_0().getTracked_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processWaypointTrackedVisit_2(associatedAdvancedRTSGameLayer, geographicMapCellPosition):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Visited: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(geographicMapCellPosition))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processWaypointTrackedWithoutProgress_2(associatedAdvancedRTSGameLayer, reason):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(reason)), self, "turnTo")
    if JThrowable.any_pending and JThrowable.pending != null: return

func wander_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(associatedAdvancedRTSGameLayer.getName_0(), self, "wander")
    if JThrowable.any_pending and JThrowable.pending != null: return

func targetDestroyed_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Target Destroyed")), self, "selected: processTargeting")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processTargeting_3(associatedAdvancedRTSGameLayer, dx, dy):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings_pWaypoint2SelectedLogHelper.DX_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(dx)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings_pWaypoint2SelectedLogHelper.DY_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(dy)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processTargeting")
    if JThrowable.any_pending and JThrowable.pending != null: return

func processTargetingNonWayPoint_3(associatedAdvancedRTSGameLayer, dx, dy):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Targeting Non Waypoint ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings_pWaypoint2SelectedLogHelper.DX_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(dx)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings_pWaypoint2SelectedLogHelper.DY_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(dy)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: processTargeting")
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(unitWaypointBehavior2.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" remove: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" because: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(reason)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: removeWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypointList_3(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(unitWaypointBehavior2.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Waypoints: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypoint2SelectedLogHelper.toString_1(list))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: removeWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypointClear_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Clearing removed waypoint")), self, "selected: removeWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func clearTarget_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Cleared Target")), self, "selected: clearTarget")
    if JThrowable.any_pending and JThrowable.pending != null: return

func addWaypointFromUser_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Adding Waypoint to Selected: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(advancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (advancedRTSGameLayer.getParentLayer_0() != null):
        stringBuffer.append_1(" With Parent: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(advancedRTSGameLayer.getParentLayer_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: onWaypointEvent")
    if JThrowable.any_pending and JThrowable.pending != null: return

func targetMovedSoRetarget_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" - target moved so retargeting")), self, "turnTo")
    if JThrowable.any_pending and JThrowable.pending != null: return

