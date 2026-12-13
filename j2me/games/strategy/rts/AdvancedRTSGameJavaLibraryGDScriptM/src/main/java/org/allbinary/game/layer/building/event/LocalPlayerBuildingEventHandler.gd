# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event
class_name LocalPlayerBuildingEventHandler
extends BasicEventHandler

const jinterfaces_LocalPlayerBuildingEventHandler = " "
const jclassname_LocalPlayerBuildingEventHandler = "org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler"
static var eventHandler = null
static func jget_eventHandler():
    jclinit_LocalPlayerBuildingEventHandler()
    return eventHandler
static func jset_eventHandler(value):
    jclinit_LocalPlayerBuildingEventHandler()
    eventHandler = value
    return value

static var jclinitstate_LocalPlayerBuildingEventHandler = false
static func jclinit_LocalPlayerBuildingEventHandler():
    if jclinitstate_LocalPlayerBuildingEventHandler:
        return
    jclinitstate_LocalPlayerBuildingEventHandler = true
    eventHandler = LocalPlayerBuildingEventHandler.new().jinit_LocalPlayerBuildingEventHandler_0()

func jfields_LocalPlayerBuildingEventHandler():
    return self

func jinit_LocalPlayerBuildingEventHandler_0():
    jclinit_LocalPlayerBuildingEventHandler()
    super.jinit_BasicEventHandler_0()
    self.jfields_LocalPlayerBuildingEventHandler()
    pass
    return self

static func getInstance_0():
    jclinit_LocalPlayerBuildingEventHandler()
    return LocalPlayerBuildingEventHandler.eventHandler

func process_2(eventObject, eventListenerInterface):
    var buildingEventListenerInterface = (eventListenerInterface)
    buildingEventListenerInterface.onBuildingEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

