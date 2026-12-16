# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayer2SelectedLogHelper
extends RTSLayer2LogHelper

const jinterfaces_RTSLayer2SelectedLogHelper = " "
const jclassname_RTSLayer2SelectedLogHelper = "org.allbinary.game.layer.RTSLayer2SelectedLogHelper"
var logUtil = null
var TRACK_TO_FIRE_OR_MOVE_pRTSLayer2SelectedLogHelper = "trackTo:fireOrMove"
var BUILDING_CHASE_pRTSLayer2SelectedLogHelper = "buildingChase"
static var instanceC = null
static func jget_instanceC():
    jclinit_RTSLayer2SelectedLogHelper()
    return instanceC
static func jset_instanceC(value):
    jclinit_RTSLayer2SelectedLogHelper()
    instanceC = value
    return value

static var jclinitstate_RTSLayer2SelectedLogHelper = false
static func jclinit_RTSLayer2SelectedLogHelper():
    if jclinitstate_RTSLayer2SelectedLogHelper:
        return
    jclinitstate_RTSLayer2SelectedLogHelper = true
    instanceC = RTSLayer2SelectedLogHelper.new().jinit_RTSLayer2SelectedLogHelper_0()

func jfields_RTSLayer2SelectedLogHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RTSLayer2SelectedLogHelper_0():
    jclinit_RTSLayer2SelectedLogHelper()
    super.jinit_RTSLayer2LogHelper_0()
    self.jfields_RTSLayer2SelectedLogHelper()
    return self

static func getInstance_0():
    jclinit_RTSLayer2SelectedLogHelper()
    return RTSLayer2SelectedLogHelper.instanceC

func steeringUp_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" steering - Up")), self, self.TRACK_TO_FIRE_OR_MOVE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func steeringFireOrStop_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" steering - Fire/All Stop")), self, self.TRACK_TO_FIRE_OR_MOVE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingAbove_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" Building Above")), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingChaseLeft_2(pathFindingLayerInterface, angle):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" steering - Going Left: ").appendint_1(angle)), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingChaseRight_2(pathFindingLayerInterface, angle):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" steering - Going Right: ").appendint_1(angle)), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingDown_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" Building Below")), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingChaseDown_2(pathFindingLayerInterface, angle):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" steering - Going Down: ").appendint_1(angle)), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingChaseUp_2(pathFindingLayerInterface, angle):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" steering - Going Up: ").appendint_1(angle)), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingLeft_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" Building Left")), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingRight_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(" Building Right")), self, self.BUILDING_CHASE_pRTSLayer2SelectedLogHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

