# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name WaypointPathRunnableBase
extends JObject

const jinterfaces_WaypointPathRunnableBase = " RunnableInterface PriorityRunnable "
const jclassname_WaypointPathRunnableBase = "org.allbinary.game.layer.WaypointPathRunnableBase"
var layerDistanceUtil_pWaypointPathRunnableBase = null
var pathFindingLayer = null
var targetPathFindingLayer = null
var priorityP = 0
var runningP = false

func jfields_WaypointPathRunnableBase():
    self.layerDistanceUtil_pWaypointPathRunnableBase = LayerDistanceUtil.getInstance_0()
    self.pathFindingLayer = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    self.targetPathFindingLayer = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    self.priorityP = Integer.MAX_VALUE
    return self

func jinit_WaypointPathRunnableBase_0():
    super.jinit_JObject_0()
    self.jfields_WaypointPathRunnableBase()
    return self

func isRunning_0():
    return self.runningP

func setRunning_1(isRunning):
    self.runningP = isRunning

func setThread_1(thread):
    pass

func setTargetLayer_1(waypointLayer):
    self.targetPathFindingLayer = waypointLayer
    setPriority_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPriority_0():
    var pathFindingLayer = self.pathFindingLayer
    var targetLayer = self.targetPathFindingLayer
    if (targetLayer != null):
        var distance = self.layerDistanceUtil_pWaypointPathRunnableBase.getDistance_2(targetLayer, pathFindingLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var distanceCategory = J.jdiv(distance, 70)
        self.priorityP = distanceCategory
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTargetLayer_0():
    return self.targetPathFindingLayer

func setUnitLayer_1(unitLayer):
    self.pathFindingLayer = unitLayer

func getPriority_0():
    return self.priorityP

func isDone_0():
    return true

func run_0():
    pass

func reset_0():
    pass

