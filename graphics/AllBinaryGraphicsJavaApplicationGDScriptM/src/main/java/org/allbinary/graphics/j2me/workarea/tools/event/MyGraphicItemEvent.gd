# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event
class_name MyGraphicItemEvent
extends EventObject

const jinterfaces_MyGraphicItemEvent = " "
const jclassname_MyGraphicItemEvent = "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent"

func jfields_MyGraphicItemEvent():
    return self

func jinit_MyGraphicItemEvent_1(source):
    super.jinit_EventObject_1(source)
    self.jfields_MyGraphicItemEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getSource_0():
    return super.getSource_0()

func toString_0():
    return super.toString_0()

func getCommand_0():
    var myEventSource = getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return myEventSource.getCommand_0()

func getTreeNode_0():
    var myEventSource = getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return myEventSource.getTreeNode_0()

func getAngle_0():
    var myEventSource = getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    return myEventSource.getAngle_0()

