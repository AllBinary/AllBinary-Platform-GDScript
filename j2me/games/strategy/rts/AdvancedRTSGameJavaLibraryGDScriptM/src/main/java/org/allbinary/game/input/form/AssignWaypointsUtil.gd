# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name AssignWaypointsUtil
extends JObject

const jinterfaces_AssignWaypointsUtil = " "
const jclassname_AssignWaypointsUtil = "org.allbinary.game.input.form.AssignWaypointsUtil"
var logUtil = null
var WAYPOINT_EVENT_pAssignWaypointsUtil = null
static var instance = null
static func jget_instance():
    jclinit_AssignWaypointsUtil()
    return instance
static func jset_instance(value):
    jclinit_AssignWaypointsUtil()
    instance = value
    return value

static var jclinitstate_AssignWaypointsUtil = false
static func jclinit_AssignWaypointsUtil():
    if jclinitstate_AssignWaypointsUtil:
        return
    jclinitstate_AssignWaypointsUtil = true
    instance = AssignWaypointsUtil.new().jinit_AssignWaypointsUtil_0()

func jfields_AssignWaypointsUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.WAYPOINT_EVENT_pAssignWaypointsUtil = RTSLayerEvent.new().jinit_RTSLayerEvent_1(NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER())
    return self

func jinit_AssignWaypointsUtil_0():
    jclinit_AssignWaypointsUtil()
    super.jinit_JObject_0()
    self.jfields_AssignWaypointsUtil()
    return self

static func getInstance_0():
    jclinit_AssignWaypointsUtil()
    return AssignWaypointsUtil.instance

func set_2(unitLayer, ownerAdvancedRTSGameLayer):
    while true:
        var list = ownerAdvancedRTSGameLayer.getWaypointBehavior_0().getOwnedWaypointList_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var unitWaypointBehavior = unitLayer.getWaypointBehavior_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                var ownedWaypointLayer = list.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.WAYPOINT_EVENT_pAssignWaypointsUtil.setRtsLayer_1(ownedWaypointLayer)
                if JThrowable.any_pending and JThrowable.pending != null: break
                unitWaypointBehavior.onWaypointEvent_1(self.WAYPOINT_EVENT_pAssignWaypointsUtil)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var waypointLayer = PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(waypointLayer, NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()):
            self.WAYPOINT_EVENT_pAssignWaypointsUtil.setRtsLayer_1(waypointLayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            unitWaypointBehavior.onWaypointEvent_1(self.WAYPOINT_EVENT_pAssignWaypointsUtil)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "set", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

