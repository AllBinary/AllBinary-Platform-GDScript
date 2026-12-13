# Generated Code Do Not Modify
# package org.allbinary.input.automation.log
class_name FrameLog
extends JObject

const jinterfaces_FrameLog = " "
const jclassname_FrameLog = "org.allbinary.input.automation.log.FrameLog"
var frame = null
var infoStringBuffer = null
var actionsStringBuffer = null
static var frameBytes = null
static func jget_frameBytes():
    jclinit_FrameLog()
    return frameBytes
static func jset_frameBytes(value):
    jclinit_FrameLog()
    frameBytes = value
    return value
static var info = null
static func jget_info():
    jclinit_FrameLog()
    return info
static func jset_info(value):
    jclinit_FrameLog()
    info = value
    return value
static var actions = null
static func jget_actions():
    jclinit_FrameLog()
    return actions
static func jset_actions(value):
    jclinit_FrameLog()
    actions = value
    return value

static var jclinitstate_FrameLog = false
static func jclinit_FrameLog():
    if jclinitstate_FrameLog:
        return
    jclinitstate_FrameLog = true
    frameBytes = J.s_getBytes_0(J.jnewstring("Frame: "))
    info = J.s_getBytes_0(J.jnewstring("Info: \n"))
    actions = J.s_getBytes_0(J.jnewstring("Actions: \n"))

func jfields_FrameLog():
    self.infoStringBuffer = StringMaker.new().jinit_StringMaker_0()
    self.actionsStringBuffer = StringMaker.new().jinit_StringMaker_0()
    return self

func jinit_FrameLog_1(frame):
    jclinit_FrameLog()
    super.jinit_JObject_0()
    self.jfields_FrameLog()
    self.frame = frame
    return self

func addInfo_1(infoString):
    self.infoStringBuffer.append_1(infoString)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addActions_1(vectorOfStrings):
    var size = vectorOfStrings.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            addAction_1(vectorOfStrings.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addAction_1(action):
    self.actionsStringBuffer.append_1(action)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.actionsStringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_0():
    var filePathStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(ImageOutputData.SAVE_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(LongUtil.fillIn_1(J.d_toString_0(self.frame)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(".txt")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePath = J.d_toString_0(filePathStringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileOutputStream = FileOutputStream.new().jinit_FileOutputStream_1(File.new().jinit_File_1(filePath))
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(FrameLog.frameBytes)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(J.s_getBytes_0(J.d_toString_0(getFrame_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(10)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(FrameLog.info)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(J.s_getBytes_0(J.d_toString_0(self.infoStringBuffer)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(10)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(FrameLog.actions)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.write_1(J.s_getBytes_0(J.d_toString_0(self.actionsStringBuffer)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    fileOutputStream.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFrame_0():
    return self.frame

