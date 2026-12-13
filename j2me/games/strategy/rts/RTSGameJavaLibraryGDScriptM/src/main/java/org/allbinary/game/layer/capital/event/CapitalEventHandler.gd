# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
class_name CapitalEventHandler
extends BasicEventHandler

const jinterfaces_CapitalEventHandler = " "
const jclassname_CapitalEventHandler = "org.allbinary.game.layer.capital.event.CapitalEventHandler"

func jfields_CapitalEventHandler():
    return self

func jinit_CapitalEventHandler_0():
    super.jinit_BasicEventHandler_0()
    self.jfields_CapitalEventHandler()
    pass
    return self

func process_2(eventObject, eventListenerInterface):
    var capitalEventListenerInterface = (eventListenerInterface)
    capitalEventListenerInterface.onCapitalChangeEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

