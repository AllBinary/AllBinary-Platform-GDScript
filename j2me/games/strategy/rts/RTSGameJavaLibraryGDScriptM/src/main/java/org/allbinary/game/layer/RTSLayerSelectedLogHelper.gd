# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerSelectedLogHelper
extends RTSLayerLogHelper

const jinterfaces_RTSLayerSelectedLogHelper = " "
const jclassname_RTSLayerSelectedLogHelper = "org.allbinary.game.layer.RTSLayerSelectedLogHelper"
var logUtil = null
var commonSeps = null
var positionStrings = null
var TRACKTO_TURNTO = "trackTo:turnTo"
static var instanceC = null
static func jget_instanceC():
    jclinit_RTSLayerSelectedLogHelper()
    return instanceC
static func jset_instanceC(value):
    jclinit_RTSLayerSelectedLogHelper()
    instanceC = value
    return value

static var jclinitstate_RTSLayerSelectedLogHelper = false
static func jclinit_RTSLayerSelectedLogHelper():
    if jclinitstate_RTSLayerSelectedLogHelper:
        return
    jclinitstate_RTSLayerSelectedLogHelper = true
    instanceC = RTSLayerSelectedLogHelper.new().jinit_RTSLayerSelectedLogHelper_0()

func jfields_RTSLayerSelectedLogHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.positionStrings = PositionStrings.getInstance_0()
    return self

func jinit_RTSLayerSelectedLogHelper_0():
    jclinit_RTSLayerSelectedLogHelper()
    super.jinit_RTSLayerLogHelper_0()
    self.jfields_RTSLayerSelectedLogHelper()
    return self

static func getInstance_0():
    jclinit_RTSLayerSelectedLogHelper()
    return RTSLayerSelectedLogHelper.instanceC

func setClosestGeographicMapCellHistory_2(associatedAdvancedRTSGameLayer, pathsList):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(CommonLabels.getInstance_0().START)
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(pathsList.size_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" -> ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(pathsList))
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: setClosestGeographicMapCellHistory")
    if JThrowable.pending != null: return

func trackTo_5(associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(nextUnvisitedPathGeographicMapCellPosition))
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
    stringBuffer.append_1(self.commonSeps.SPACE)
    if JThrowable.pending != null: return
    stringBuffer.append_1(reason)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, "selected: trackTo")
    if JThrowable.pending != null: return

func turnTo_8(associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return
    stringBuffer.append_1(associatedAdvancedRTSGameLayer.getName_0())
    if JThrowable.pending != null: return
    stringBuffer.append_1(" steering - ")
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
    stringBuffer.append_1(" angle: ")
    if JThrowable.pending != null: return
    stringBuffer.appendint_1(angle)
    if JThrowable.pending != null: return
    stringBuffer.append_1(" movementAngle: ")
    if JThrowable.pending != null: return
    stringBuffer.append_1(movementAngle.name)
    if JThrowable.pending != null: return
    stringBuffer.append_1(self.commonSeps.FORWARD_SLASH)
    if JThrowable.pending != null: return
    stringBuffer.appendshort_1(movementAngle.getValue_0())
    if JThrowable.pending != null: return
    if (angleInfo != null):
        var angleIncrement = angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()
        if JThrowable.pending != null: return
        stringBuffer.append_1(" angleIncrement: ")
        if JThrowable.pending != null: return
        stringBuffer.appendshort_1(angleIncrement)
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return
    stringBuffer.append_1(" Evading: ")
    if JThrowable.pending != null: return
    stringBuffer.appendboolean_1(evading)
    if JThrowable.pending != null: return
    self.logUtil.putF_3(stringBuffer.toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func doneMoving_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - done moving 0,0").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func closeEnough_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - close enough").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func movingLeft_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingLeft").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func movingRight_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingRight").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func movingUp_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingUp").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func movingDown_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingDown").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func currentMoveEnded_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func evade_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - evade").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func rotateLeft_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - rotating left").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func rotateRight_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - rotating right").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func handle_2(associatedAdvancedRTSGameLayer, movementAngle):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - movementAngle: ").append_1(movementAngle.name).append_1(self.commonSeps.FORWARD_SLASH).appendshort_1(movementAngle.getValue_0()).toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func noRotation_1(associatedAdvancedRTSGameLayer):
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - Do not rotate").toString_0(), self, self.TRACKTO_TURNTO)
    if JThrowable.pending != null: return

func notOnPath_4(associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.pending != null: return
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1(associatedAdvancedRTSGameLayer.getName_0()).append_1(CommonSeps.getInstance_0().SPACE).appendint_1(geographicMapCellHistory.getTotalVisited_0()).append_1(CommonSeps.getInstance_0().SPACE).append_1(stringUtil.toString_1(currentGeographicMapCellPosition)).append_1(" - trying to move but not on path: ").append_1(stringUtil.toString_1(pathList)).toString_0(), self, "turnTo")
    if JThrowable.pending != null: return

