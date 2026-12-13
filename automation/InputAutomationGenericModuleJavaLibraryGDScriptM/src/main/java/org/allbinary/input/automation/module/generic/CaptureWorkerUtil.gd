# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name CaptureWorkerUtil
extends JObject

const jinterfaces_CaptureWorkerUtil = " "
const jclassname_CaptureWorkerUtil = "org.allbinary.input.automation.module.generic.CaptureWorkerUtil"
var logUtil = null

func jfields_CaptureWorkerUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CaptureWorkerUtil_0():
    super.jinit_JObject_0()
    self.jfields_CaptureWorkerUtil()
    pass
    return self

static func processProfileActionConditions_2(vector, frame):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3(commonStrings.START, "CaptureWorkerUtil", "processProfileActionConditions")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var profileActionConditionInterface = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if profileActionConditionInterface.shouldProcess_1(frame):
                profileActionConditionInterface.process_1(frame)
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                pass
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

