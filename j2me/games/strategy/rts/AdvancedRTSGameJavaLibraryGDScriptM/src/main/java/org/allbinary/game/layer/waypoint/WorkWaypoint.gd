# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WorkWaypoint
extends Waypoint

const jinterfaces_WorkWaypoint = " "
const jclassname_WorkWaypoint = "org.allbinary.game.layer.waypoint.WorkWaypoint"
static var ID = null
static func jget_ID():
    jclinit_WorkWaypoint()
    return ID
static func jset_ID(value):
    jclinit_WorkWaypoint()
    ID = value
    return value

static var jclinitstate_WorkWaypoint = false
static func jclinit_WorkWaypoint():
    if jclinitstate_WorkWaypoint:
        return
    jclinitstate_WorkWaypoint = true
    ID = SmallIntegerSingletonFactory.getInstance_0().getAt_1(25)

func jfields_WorkWaypoint():
    return self

func jinit_WorkWaypoint_1(ownerLayer):
    jclinit_WorkWaypoint()
    super.jinit_Waypoint_2(ownerLayer, WorkSound.getInstance_0())
    self.jfields_WorkWaypoint()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func visit_1(unitLayer):
    if not J.jsame(unitLayer.getGroupInterface_0()[0], self.ownerLayer.getGroupInterface_0()[0]):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = getConnectedWaypointList_0().size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var occupyList = self.ownerLayer.getGeographicMapCellPositionArea_0().getOccupyingGeographicMapCellPositionList_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var outOfResources = true
        var geologicalGeographicMapCellPosition = null
        var geologicalResource = null
        if true:
            var index = occupyList.size_0()
            var jfor0 = true
            while true:
                if jfor0:
                    jfor0 = false
                else:
                    pass
                index = J.jint(index - 1)
                var jtemp4 = index
                if not ((jtemp4 >= 0)): break
                geologicalGeographicMapCellPosition = occupyList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (geologicalResource.getTotal_0() >= 1):
                    outOfResources = false
                    var maxResourceLoad = J.jd2i(unitLayer.getMaxResourceLoad_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    geologicalResource.remove_1(maxResourceLoad)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    unitLayer.setLoad_1(maxResourceLoad)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var waypointInfoHudPaintable = self.ownerLayer.getHudPaintable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(self.ownerLayer, waypointInfoHudPaintable.getRtsLayer_0()):
            waypointInfoHudPaintable.updateSelectionInfo_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not outOfResources):
            var unitWaypointBehavior = unitLayer.getWaypointBehavior_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var rtsLayer = null
            while (getConnectedWaypointList_0().size_0() > 0):
                rtsLayer = getConnectedWaypointList_0().get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if rtsLayer.isDestroyed_0():
                    getConnectedWaypointList_0().remove_1(rtsLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                else:
                    unitWaypointBehavior.insertWaypoint_2(0, rtsLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getType_0():
    return 2

