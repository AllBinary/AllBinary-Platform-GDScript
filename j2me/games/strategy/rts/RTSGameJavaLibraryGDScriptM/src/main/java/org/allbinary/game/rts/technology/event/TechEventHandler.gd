# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event
class_name TechEventHandler
extends BasicEventHandler

const jinterfaces_TechEventHandler = " "
const jclassname_TechEventHandler = "org.allbinary.game.rts.technology.event.TechEventHandler"
static var eventHandler = null
static func jget_eventHandler():
    jclinit_TechEventHandler()
    return eventHandler
static func jset_eventHandler(value):
    jclinit_TechEventHandler()
    eventHandler = value
    return value

static var jclinitstate_TechEventHandler = false
static func jclinit_TechEventHandler():
    if jclinitstate_TechEventHandler:
        return
    jclinitstate_TechEventHandler = true
    eventHandler = TechEventHandler.new().jinit_TechEventHandler_0()

func jfields_TechEventHandler():
    return self

func jinit_TechEventHandler_0():
    jclinit_TechEventHandler()
    super.jinit_BasicEventHandler_0()
    self.jfields_TechEventHandler()
    pass
    return self

static func getInstance_0():
    jclinit_TechEventHandler()
    return TechEventHandler.eventHandler

func process_2(eventObject, eventListenerInterface):
    var techEventListenerInterface = (eventListenerInterface)
    techEventListenerInterface.onTechEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

