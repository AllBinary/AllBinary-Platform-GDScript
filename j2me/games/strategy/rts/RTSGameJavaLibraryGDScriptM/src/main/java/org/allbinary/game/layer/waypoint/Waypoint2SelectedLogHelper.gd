# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name Waypoint2SelectedLogHelper
extends Waypoint2LogHelper

const jinterfaces_Waypoint2SelectedLogHelper = " "
const jclassname_Waypoint2SelectedLogHelper = "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper"
var logUtil = null
var commonSeps = null
var positionStrings = null
var stringUtil = null
var ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: "
var CLOSE_RANGE = "closeRange: "
var SENSOR_RANGE = " sensorRange: "
var ONLY_TARGETS = " Only Targets: "
var SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: "
var CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: "
var CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: "
var PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1"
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
    self.commonSeps = CommonSeps.getInstance_0()
    self.positionStrings = PositionStrings.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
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
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.CLOSE_RANGE)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(closeRange)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.SENSOR_RANGE)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(sensorRange)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: initRange")
    if JThrowable.pending != null: return

func processPossibleTarget_6(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed):
    if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0() and waypointBehaviorBase.isInSensorRange_2(layerInterface, anotherTargetDistance)):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.pending != null: return
        stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
        if JThrowable.pending != null: return
        stringBuffer.append_1(self.ONLY_TARGETS)
        if JThrowable.pending != null: return
        stringBuffer.appendboolean_1(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0())
        if JThrowable.pending != null: return
        stringBuffer.append_1(self.SHORTER_THAN_CURRENT_TARGET_DISTANCE)
        if JThrowable.pending != null: return
        stringBuffer.appendboolean_1(isShorterThanCurrentTargetDistance)
        if JThrowable.pending != null: return
        stringBuffer.append_1(self.CURRENT_TARGET_DESTROYED)
        if JThrowable.pending != null: return
        stringBuffer.appendboolean_1(isCurrentTargetDestroyed)
        if JThrowable.pending != null: return
        stringBuffer.append_1(self.CURRENT_TARGET_NOT_AVAILABLE)
        if JThrowable.pending != null: return
        stringBuffer.appendboolean_1(((waypointBehaviorBase.getCurrentTargetLayerInterface_0() == null)))
        if JThrowable.pending != null: return
        self.logUtil.putF_3(stringBuffer.toString_0(), self, self.PROCESS_POSSIBLE_TARGET)
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

func processSetTarget_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.ENEMY_POSSIBLE_TARGET)
    if JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" anotherTargetDistance: ")
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(anotherTargetDistance)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processPossibleTarget2")
    if JThrowable.pending != null: return

func processPossibleTargetCloser_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.ENEMY_POSSIBLE_TARGET)
    if JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" anotherTargetDistance: ")
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(anotherTargetDistance)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processPossibleTarget3")
    if JThrowable.pending != null: return

func setTarget_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" targeting: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" at: ")
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(anotherTargetDistance)
    if JThrowable.pending != null: return
    stringBuffer.append_1(" instead of: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0())
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: setTarget")
    if JThrowable.pending != null: return

func setTargetPath_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3("Target Destroyed", self, "selected: setTargetPath")
    if JThrowable.pending != null: return

func setTargetPathIgnoreNewPath_2(associatedAdvancedRTSGameLayer, waypointBehaviorBase):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Set Path To Target: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetLayerInterface_0().getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: setTargetPath")
    if JThrowable.pending != null: return

func processWaypoint_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Size: ")
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(size)
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Waypoint: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(targetLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Target: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
    if JThrowable.pending != null: return
    stringBuffer.append_1(" isTrackingWaypoint: ")
    if JThrowable.pending != null: return
    stringBuffer.appendboolean_1(waypointBehaviorBase.isTrackingWaypoint_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" WaypointOverridesAttacking: ")
    if JThrowable.pending != null: return
    stringBuffer.appendboolean_1(waypointBehaviorBase.isWaypointOverridesAttacking_0())
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processWaypoint")
    if JThrowable.pending != null: return

func processWaypointTracked_2(associatedAdvancedRTSGameLayer, waypointBehaviorBase):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" currentPathGeographicMapCellPosition: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition_0()))
    if JThrowable.pending != null: return
    stringBuffer.append_1(" nextUnvisitedPathGeographicMapCellPosition: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()))
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Tracked: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(waypointBehaviorBase.getCurrentGeographicMapCellHistory_0().getTracked_0()))
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processWaypoint")
    if JThrowable.pending != null: return

func processWaypointTrackedVisit_2(associatedAdvancedRTSGameLayer, geographicMapCellPosition):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Visited: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(geographicMapCellPosition))
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processWaypoint")
    if JThrowable.pending != null: return

func processWaypointTrackedWithoutProgress_2(associatedAdvancedRTSGameLayer, reason):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(reason).toString_0(), self, "turnTo")
    if JThrowable.pending != null: return

func wander_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(associatedAdvancedRTSGameLayer.getName_0(), self, "wander")
    if JThrowable.pending != null: return

func targetDestroyed_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Target Destroyed").toString_0(), self, "selected: processTargeting")
    if JThrowable.pending != null: return

func processTargeting_3(associatedAdvancedRTSGameLayer, dx, dy):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings.DX_LABEL)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(dx)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings.DY_LABEL)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(dy)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processTargeting")
    if JThrowable.pending != null: return

func processTargetingNonWayPoint_3(associatedAdvancedRTSGameLayer, dx, dy):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Targeting Non Waypoint ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings.DX_LABEL)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(dx)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.positionStrings.DY_LABEL)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(dy)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: processTargeting")
    if JThrowable.pending != null: return

func removeWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(unitWaypointBehavior2.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" remove: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(waypointLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" because: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(reason)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: removeWaypoint")
    if JThrowable.pending != null: return

func removeWaypointList_3(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(unitWaypointBehavior2.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Waypoints: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil.toString_1(list))
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: removeWaypoint")
    if JThrowable.pending != null: return

func removeWaypointClear_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Clearing removed waypoint").toString_0(), self, "selected: removeWaypoint")
    if JThrowable.pending != null: return

func clearTarget_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Cleared Target").toString_0(), self, "selected: clearTarget")
    if JThrowable.pending != null: return

func addWaypointFromUser_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Adding Waypoint to Selected: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(advancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    if (advancedRTSGameLayer.getParentLayer_0() != null):
        stringBuffer.append_1(" With Parent: ")
        if JThrowable.pending != null: return
        stringBuffer.append_1(advancedRTSGameLayer.getParentLayer_0().getName_0())
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: onWaypointEvent")
    if JThrowable.pending != null: return

func targetMovedSoRetarget_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" - target moved so retargeting").toString_0(), self, "turnTo")
    if JThrowable.pending != null: return

