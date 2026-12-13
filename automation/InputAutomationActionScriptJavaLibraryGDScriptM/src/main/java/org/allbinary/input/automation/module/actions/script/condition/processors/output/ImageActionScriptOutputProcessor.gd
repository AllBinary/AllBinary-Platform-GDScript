# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name ImageActionScriptOutputProcessor
extends JObject

const jinterfaces_ImageActionScriptOutputProcessor = " "
const jclassname_ImageActionScriptOutputProcessor = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor"
var logUtil = null

func jfields_ImageActionScriptOutputProcessor():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ImageActionScriptOutputProcessor_0():
    super.jinit_JObject_0()
    self.jfields_ImageActionScriptOutputProcessor()
    pass
    return self

static func process_2(imageActionScriptOutputInterface, frame):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3((J.jstrs("Start - Processing at: ") + J.jstrs(J.d_toString_0(imageActionScriptOutputInterface))), "ImageActionScriptOutputProcessor", commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageTypes = imageActionScriptOutputInterface.getImageTypes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = imageTypes.getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var imageType = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var imageIOInterface = InputImageIOInterfaceFactory.getInstance_1(imageType)
            if JThrowable.any_pending and JThrowable.pending != null: return
            imageIOInterface.save_1(frame)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

