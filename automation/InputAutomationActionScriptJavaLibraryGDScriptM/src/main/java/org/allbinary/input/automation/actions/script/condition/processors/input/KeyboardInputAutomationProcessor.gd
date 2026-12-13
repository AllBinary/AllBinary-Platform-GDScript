# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name KeyboardInputAutomationProcessor
extends JObject

const jinterfaces_KeyboardInputAutomationProcessor = " "
const jclassname_KeyboardInputAutomationProcessor = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor"

func jfields_KeyboardInputAutomationProcessor():
    return self

func jinit_KeyboardInputAutomationProcessor_0():
    super.jinit_JObject_0()
    self.jfields_KeyboardInputAutomationProcessor()
    pass
    return self

static func process_1(keyActionScriptInputInterface):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstrs(J.d_toString_0(keyActionScriptInputInterface))), "KeyInputAutomationProcessor", commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inputRobotInterface = keyActionScriptInputInterface.getInputRobotInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var integer = keyActionScriptInputInterface.getKeyArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (keyActionScriptInputInterface.getDelayBetweenKeys_0() == 0):
        if true:
            var index = 0
            while (index < J.jlen(keyActionScriptInputInterface.getKeyArray_0())):
                if keyActionScriptInputInterface.isPress_0():
                    inputRobotInterface.keyPress_1(integer[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThread.sleep_1(keyActionScriptInputInterface.getTime_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = (((int(J.jlen(keyActionScriptInputInterface.getKeyArray_0()) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                if keyActionScriptInputInterface.isRelease_0():
                    inputRobotInterface.keyRelease_1(integer[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if true:
            var index = 0
            while (index < J.jlen(keyActionScriptInputInterface.getKeyArray_0())):
                if keyActionScriptInputInterface.isPress_0():
                    inputRobotInterface.keyPress_1(integer[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                JThread.sleep_1(keyActionScriptInputInterface.getTime_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                if keyActionScriptInputInterface.isRelease_0():
                    inputRobotInterface.keyRelease_1(integer[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(keyActionScriptInputInterface.getDelayBetweenKeys_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                var toLong = 0
                while ((not timeHelper.isTimeTNT_0()) or (toLong > 6000)):
                    toLong = J.jint(toLong + 1)
                    JThread.sleep_1(50)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

