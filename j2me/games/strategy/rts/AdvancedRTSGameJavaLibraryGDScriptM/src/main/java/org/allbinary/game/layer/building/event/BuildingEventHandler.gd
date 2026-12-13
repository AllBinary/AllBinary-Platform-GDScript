# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event
class_name BuildingEventHandler
extends BasicEventHandler

const jinterfaces_BuildingEventHandler = " "
const jclassname_BuildingEventHandler = "org.allbinary.game.layer.building.event.BuildingEventHandler"
static var eventHandler = null
static func jget_eventHandler():
    jclinit_BuildingEventHandler()
    return eventHandler
static func jset_eventHandler(value):
    jclinit_BuildingEventHandler()
    eventHandler = value
    return value

static var jclinitstate_BuildingEventHandler = false
static func jclinit_BuildingEventHandler():
    if jclinitstate_BuildingEventHandler:
        return
    jclinitstate_BuildingEventHandler = true
    eventHandler = BuildingEventHandler.new().jinit_BuildingEventHandler_0()

func jfields_BuildingEventHandler():
    return self

func jinit_BuildingEventHandler_0():
    jclinit_BuildingEventHandler()
    super.jinit_BasicEventHandler_0()
    self.jfields_BuildingEventHandler()
    pass
    return self

static func getInstance_0():
    jclinit_BuildingEventHandler()
    return BuildingEventHandler.eventHandler

func process_2(eventObject, eventListenerInterface):
    var buildingEventListenerInterface = (eventListenerInterface)
    buildingEventListenerInterface.onBuildingEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

