# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event
class_name WaypointEventHandler
extends BasicEventHandler

const jinterfaces_WaypointEventHandler = " "
const jclassname_WaypointEventHandler = "org.allbinary.game.layer.waypoint.event.WaypointEventHandler"

func jfields_WaypointEventHandler():
    return self

func jinit_WaypointEventHandler_0():
    super.jinit_BasicEventHandler_0()
    self.jfields_WaypointEventHandler()
    pass
    return self

func process_2(eventObject, eventListenerInterface):
    var waypointEventListenerInterface = (eventListenerInterface)
    waypointEventListenerInterface.onWaypointEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

