# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointSelectedLogHelper
extends WaypointLogHelper

const jinterfaces_WaypointSelectedLogHelper = " "
const jclassname_WaypointSelectedLogHelper = "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper"
var logUtil = null
var commonSeps_pWaypointSelectedLogHelper = null
var stringUtil_pWaypointSelectedLogHelper = null
static var instanceC = null
static func jget_instanceC():
    jclinit_WaypointSelectedLogHelper()
    return instanceC
static func jset_instanceC(value):
    jclinit_WaypointSelectedLogHelper()
    instanceC = value
    return value

static var jclinitstate_WaypointSelectedLogHelper = false
static func jclinit_WaypointSelectedLogHelper():
    if jclinitstate_WaypointSelectedLogHelper:
        return
    jclinitstate_WaypointSelectedLogHelper = true
    instanceC = WaypointSelectedLogHelper.new().jinit_WaypointSelectedLogHelper_0()

func jfields_WaypointSelectedLogHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonSeps_pWaypointSelectedLogHelper = CommonSeps.getInstance_0()
    self.stringUtil_pWaypointSelectedLogHelper = StringUtil.getInstance_0()
    return self

func jinit_WaypointSelectedLogHelper_0():
    jclinit_WaypointSelectedLogHelper()
    super.jinit_WaypointLogHelper_0()
    self.jfields_WaypointSelectedLogHelper()
    return self

static func getInstance_0():
    jclinit_WaypointSelectedLogHelper()
    return WaypointSelectedLogHelper.instanceC

func onWaypointEvent_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" onWaypointEvent: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(advancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (advancedRTSGameLayer.getParentLayer_0() != null):
        stringBuffer.append_1(" With Parent: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(advancedRTSGameLayer.getParentLayer_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "onWaypointEvent")
    if JThrowable.any_pending and JThrowable.pending != null: return

func addWaypointFromBuilding_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Adding Waypoint: ")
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

func addWaypointFromBuildingList_3(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Waypoints: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypointSelectedLogHelper.toString_1(list))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: onWaypointEvent")
    if JThrowable.any_pending and JThrowable.pending != null: return

func insertWaypoint_4(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypointSelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Insert: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(rtsLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" for Waypoint: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: insertWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func insertWaypointList_5(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypointSelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(waypointName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Insert: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(rtsLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Waypoints: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypointSelectedLogHelper.toString_1(list))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: insertWaypoint")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRandomGeographicMapCellHistoryList_2(associatedAdvancedRTSGameLayer, pathsList):
    var size = pathsList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps_pWaypointSelectedLogHelper.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(CommonLabels.getInstance_0().START)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" -> ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.stringUtil_pWaypointSelectedLogHelper.toString_1(pathsList))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selected: setRandomGeographicMapCellHistory")
    if JThrowable.any_pending and JThrowable.pending != null: return

func moveAwayFromBuilding_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" Trying to move away from building")), self, "selected: moveAwayFromBuilding")
    if JThrowable.any_pending and JThrowable.pending != null: return

func needToMove_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(unitWaypointBehavior.getMovementLogicAsString_0())), self, "needToMove")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRandomGeographicMapCellHistory_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" pathsList is null")), self, "setRandomGeographicMapCellHistory")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setCurrentPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition):
    if (existingCurrentPathGeographicMapCellPosition == null):
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" currentPathGeographicMapCellPosition: ").append_1(self.stringUtil_pWaypointSelectedLogHelper.toString_1(currentPathGeographicMapCellPosition))), self, "setCurrentPathGeographicMapCellPosition")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setNextUnvisitedPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition):
    if not J.jsame(existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition):
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" nextUnvisitedPathGeographicMapCellPosition: ").append_1(self.stringUtil_pWaypointSelectedLogHelper.toString_1(nextUnvisitedPathGeographicMapCellPosition))), self, "setNextUnvisitedPathGeographicMapCellPosition")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

