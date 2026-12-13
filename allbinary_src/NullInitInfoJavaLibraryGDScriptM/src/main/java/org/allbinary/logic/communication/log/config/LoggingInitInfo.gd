# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
class_name LoggingInitInfo
extends JObject

const jinterfaces_LoggingInitInfo = " "
const jclassname_LoggingInitInfo = "org.allbinary.logic.communication.log.config.LoggingInitInfo"
static var logConfigInfoList = null
static func jget_logConfigInfoList():
    return logConfigInfoList
static func jset_logConfigInfoList(value):
    logConfigInfoList = value
    return value
static var hasRead = false
static func jget_hasRead():
    return hasRead
static func jset_hasRead(value):
    hasRead = value
    return value

func jfields_LoggingInitInfo():
    return self

func jinit_LoggingInitInfo_0():
    super.jinit_JObject_0()
    self.jfields_LoggingInitInfo()
    pass
    return self

static func write_0():
    while true:
        LoggingInitInfo.hasRead = false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func read_0():
    while true:
        pass
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func setHasRead_1(value):
    LoggingInitInfo.hasRead = value

static func updateIfNeeded_0():
    if (not LoggingInitInfo.hasRead):
        LoggingInitInfo.read_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        LoggingInitInfo.hasRead = true
        if (LoggingInitInfo.logConfigInfoList == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Read Failed"))
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

static func set_1(logConfigInfoList):
    LoggingInitInfo.logConfigInfoList = logConfigInfoList

static func get_0():
    LoggingInitInfo.updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return LoggingInitInfo.logConfigInfoList

static func getTypeList_0():
    LoggingInitInfo.updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allLogTypeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = LoggingInitInfo.logConfigInfoList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var logConfigInfo = LoggingInitInfo.logConfigInfoList.objectArray[index]
            var logTypeVector = logConfigInfo.getTypeVector_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if logConfigInfo.isEnabled_0():
                allLogTypeVector.addAllList_1(logTypeVector)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return allLogTypeVector

func getNumberOfLogConfigs_0():
    return LoggingInitInfo.logConfigInfoList.size_0()

func toString_0():
    while true:
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return "Error"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

