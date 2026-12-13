# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name WaypointPathRunnable
extends WaypointPathRunnableBase

const jinterfaces_WaypointPathRunnable = " "
const jclassname_WaypointPathRunnable = "org.allbinary.game.layer.WaypointPathRunnable"
var logUtil = null

func jfields_WaypointPathRunnable():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_WaypointPathRunnable_0():
    super.jinit_WaypointPathRunnableBase_0()
    self.jfields_WaypointPathRunnable()
    pass
    return self

func run_0():
    while true:
        self.pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(self.pathFindingLayer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var waypointBehavior = self.pathFindingLayer.getWaypointBehavior_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var geographicMapCellPosition = self.pathFindingLayer.getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (geographicMapCellPosition == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Should never be running here"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        waypointBehavior.setWaypointPathsList_1(self.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListRunnable_1(geographicMapCellPosition))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(self.pathFindingLayer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThread.sleep_1((15 + ((self.priorityP * 2))))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isDone_0():
    return true

