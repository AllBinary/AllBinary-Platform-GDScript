# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas.event
class_name MyCanvasEvent
extends EventObject

const jinterfaces_MyCanvasEvent = " "
const jclassname_MyCanvasEvent = "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"

func jfields_MyCanvasEvent():
    return self

func jinit_MyCanvasEvent_1(source):
    super.jinit_EventObject_1(source)
    self.jfields_MyCanvasEvent()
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

