# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event
class_name WaypointEventHandlerFactory
extends JObject

const jinterfaces_WaypointEventHandlerFactory = " "
const jclassname_WaypointEventHandlerFactory = "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory"
static var eventHandlerArray = null
static func jget_eventHandlerArray():
    jclinit_WaypointEventHandlerFactory()
    return eventHandlerArray
static func jset_eventHandlerArray(value):
    jclinit_WaypointEventHandlerFactory()
    eventHandlerArray = value
    return value

static var jclinitstate_WaypointEventHandlerFactory = false
static func jclinit_WaypointEventHandlerFactory():
    if jclinitstate_WaypointEventHandlerFactory:
        return
    jclinitstate_WaypointEventHandlerFactory = true
    eventHandlerArray = [WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0(), WaypointEventHandler.new().jinit_WaypointEventHandler_0()]

func jfields_WaypointEventHandlerFactory():
    return self

func jinit_WaypointEventHandlerFactory_0():
    jclinit_WaypointEventHandlerFactory()
    super.jinit_JObject_0()
    self.jfields_WaypointEventHandlerFactory()
    return self

static func getInstance_1(groupInterface):
    jclinit_WaypointEventHandlerFactory()
    var groupId = J.jd2i(groupInterface.getGroupId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return WaypointEventHandlerFactory.eventHandlerArray[groupId]

static func removeAll_0():
    jclinit_WaypointEventHandlerFactory()
    if true:
        var index = (((int(J.jlen(WaypointEventHandlerFactory.eventHandlerArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            WaypointEventHandlerFactory.eventHandlerArray[index].removeAllListeners_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

