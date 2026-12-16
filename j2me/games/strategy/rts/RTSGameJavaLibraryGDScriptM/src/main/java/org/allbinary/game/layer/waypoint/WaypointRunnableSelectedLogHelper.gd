# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointRunnableSelectedLogHelper
extends WaypointRunnableLogHelper

const jinterfaces_WaypointRunnableSelectedLogHelper = " "
const jclassname_WaypointRunnableSelectedLogHelper = "org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper"
var logUtil = null
var commonStrings_pWaypointRunnableSelectedLogHelper = null
static var instanceC = null
static func jget_instanceC():
    jclinit_WaypointRunnableSelectedLogHelper()
    return instanceC
static func jset_instanceC(value):
    jclinit_WaypointRunnableSelectedLogHelper()
    instanceC = value
    return value

static var jclinitstate_WaypointRunnableSelectedLogHelper = false
static func jclinit_WaypointRunnableSelectedLogHelper():
    if jclinitstate_WaypointRunnableSelectedLogHelper:
        return
    jclinitstate_WaypointRunnableSelectedLogHelper = true
    instanceC = WaypointRunnableSelectedLogHelper.new().jinit_WaypointRunnableSelectedLogHelper_0()

func jfields_WaypointRunnableSelectedLogHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pWaypointRunnableSelectedLogHelper = CommonStrings.getInstance_0()
    return self

func jinit_WaypointRunnableSelectedLogHelper_0():
    jclinit_WaypointRunnableSelectedLogHelper()
    super.jinit_WaypointRunnableLogHelper_0()
    self.jfields_WaypointRunnableSelectedLogHelper()
    return self

static func getInstance_0():
    jclinit_WaypointRunnableSelectedLogHelper()
    return WaypointRunnableSelectedLogHelper.instanceC

func start_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(self.commonStrings_pWaypointRunnableSelectedLogHelper.START_RUNNABLE)), self, self.commonStrings_pWaypointRunnableSelectedLogHelper.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return

func end_1(pathFindingLayerInterface):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(pathFindingLayerInterface.getName_0()).append_1(self.commonStrings_pWaypointRunnableSelectedLogHelper.END_RUNNABLE)), self, self.commonStrings_pWaypointRunnableSelectedLogHelper.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return

