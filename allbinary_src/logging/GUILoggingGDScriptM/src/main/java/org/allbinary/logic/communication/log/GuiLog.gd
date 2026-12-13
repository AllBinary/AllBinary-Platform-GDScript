# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name GuiLog
extends JObject

const jinterfaces_GuiLog = " "
const jclassname_GuiLog = "org.allbinary.logic.communication.log.GuiLog"
var logFormatUtil = null
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_GuiLog()
    return instance
static func jset_instance(value):
    jclinit_GuiLog()
    instance = value
    return value

static var jclinitstate_GuiLog = false
static func jclinit_GuiLog():
    if jclinitstate_GuiLog:
        return
    jclinitstate_GuiLog = true
    instance = GuiLog.new().jinit_GuiLog_0()

func jfields_GuiLog():
    self.logFormatUtil = LogFormatUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GuiLog()
    return GuiLog.instance

func jinit_GuiLog_0():
    jclinit_GuiLog()
    super.jinit_JObject_0()
    self.jfields_GuiLog()
    pass
    return self

func showDialog_1(msg):
    var error = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = (((int(J.s_length_0(msg) * 9) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = size
    if (x > 550):
        x = 550
    error.getContentPane_0().setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 255):
        var y = 550
        error.setSize_2(x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
        error.getContentPane_0().add_1(JScrollPane.new().jinit_JScrollPane_1(JTextArea.new().jinit_JTextArea_1(msg)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (size > 0):
        var y = 50
        error.setSize_2(x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
        error.getContentPane_0().add_1(JScrollPane.new().jinit_JScrollPane_1(JLabel.new().jinit_JLabel_1(msg)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    error.show_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func put_3_String_Object_String(specialMessage, anyType, functionName):
    return put_4_String_Object_String_Exception(specialMessage, anyType, functionName, null)

func put_4_String_Object_String_Exception(specialMessage, anyType, functionName, exception):
    while true:
        var data = self.logFormatUtil.get_4(specialMessage, J.d_getClass_0(anyType).getName_0(), functionName, exception)
        if JThrowable.any_pending and JThrowable.pending != null: break
        showDialog_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return data
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self, "put", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Logging Error"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func put_3_String_String_String(specialMessage, className, functionName):
    return put_4_String_String_String_Exception(specialMessage, className, functionName, null)

func put_4_String_String_String_Exception(specialMessage, className, functionName, exception):
    while true:
        var data = self.logFormatUtil.get_4(specialMessage, className, functionName, exception)
        if JThrowable.any_pending and JThrowable.pending != null: break
        showDialog_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return data
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self, "put", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Logging Error"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

