# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name MouseInputAutomationProcessor
extends JObject

const jinterfaces_MouseInputAutomationProcessor = " "
const jclassname_MouseInputAutomationProcessor = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor"

func jfields_MouseInputAutomationProcessor():
    return self

func jinit_MouseInputAutomationProcessor_0():
    super.jinit_JObject_0()
    self.jfields_MouseInputAutomationProcessor()
    pass
    return self

static func process_1(mouseActionScriptInputInterface):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Start - Processing Mouse Input at: ").append_1(J.d_toString_0(mouseActionScriptInputInterface.getPoint_0())).append_1(" clicks: ").appendint_1(mouseActionScriptInputInterface.getButtonClicks_0())), "MouseInputAutomationProcessor", commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inputRobotInterface = mouseActionScriptInputInterface.getInputRobotInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((mouseActionScriptInputInterface.getPoint_0().x != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and (mouseActionScriptInputInterface.getPoint_0().y != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        inputRobotInterface.mouseMove_1(mouseActionScriptInputInterface.getPoint_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    JThread.sleep_1(mouseActionScriptInputInterface.getTime_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (mouseActionScriptInputInterface.getButtonClicks_0() != 0):
        inputRobotInterface.mousePress_1(mouseActionScriptInputInterface.getButtonClicks_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThread.sleep_1(mouseActionScriptInputInterface.getTime_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        inputRobotInterface.mouseRelease_1(mouseActionScriptInputInterface.getButtonClicks_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    JThread.sleep_1(mouseActionScriptInputInterface.getTime_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

