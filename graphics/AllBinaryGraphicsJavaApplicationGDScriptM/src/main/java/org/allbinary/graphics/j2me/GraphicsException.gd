# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me
class_name GraphicsException
extends Exception

const jinterfaces_GraphicsException = " "
const jclassname_GraphicsException = "org.allbinary.graphics.j2me.GraphicsException"
var logUtil = null
var guiLog = null

func jfields_GraphicsException():
    self.logUtil = LogUtil.getInstance_0()
    self.guiLog = GuiLog.getInstance_0()
    return self

func jinit_GraphicsException_3_String_Object_String(msg, obj, method):
    super.jinit_Exception_1(msg)
    self.jfields_GraphicsException()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.guiLog.showDialog_1(msg)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.put_4(msg, obj, method, self)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GraphicsException_3_String_String_String(msg, className, method):
    super.jinit_Exception_1(msg)
    self.jfields_GraphicsException()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.guiLog.showDialog_1(msg)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.put_4(msg, className, method, self)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

