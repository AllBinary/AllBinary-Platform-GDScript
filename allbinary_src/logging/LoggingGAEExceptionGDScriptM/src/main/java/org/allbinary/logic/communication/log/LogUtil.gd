# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name LogUtil
extends JObject

const jinterfaces_LogUtil = " "
const jclassname_LogUtil = "org.allbinary.logic.communication.log.LogUtil"
var logger = null
var logFormatUtil = null
static var instance = null
static func jget_instance():
    jclinit_LogUtil()
    return instance
static func jset_instance(value):
    jclinit_LogUtil()
    instance = value
    return value

static var jclinitstate_LogUtil = false
static func jclinit_LogUtil():
    if jclinitstate_LogUtil:
        return
    jclinitstate_LogUtil = true
    instance = LogUtil.new().jinit_LogUtil_0()

func jfields_LogUtil():
    self.logger = JLogger.getLogger_1(J.jclassof("LogUtil").getName_0())
    self.logFormatUtil = LogFormatUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_LogUtil()
    return LogUtil.instance

func jinit_LogUtil_0():
    jclinit_LogUtil()
    super.jinit_JObject_0()
    self.jfields_LogUtil()
    pass
    return self

func init_0():
    PreLogUtil.put_3("Loggin Initialized", self, "init()")
    if JThrowable.any_pending and JThrowable.pending != null: return

func putL_1(log):
    var exception = log.getThrowable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        if (exception != null):
            var specialMessage = log.getSpecialMessage_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var anyType = log.getObject_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var functionName = log.getFunctionName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var className = CommonStrings.getInstance_0().EMPTY
            if JThrowable.any_pending and JThrowable.pending != null: break
            var clazz = J.d_getClass_0(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (clazz.getName_0() != null):
                className = clazz.getName_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var message = self.logFormatUtil.get_4(className, functionName, specialMessage, exception)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logger.log_2(Level.INFO, message)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func put_4(specialMessage, anyType, functionName, exception):
    while true:
        var className = CommonStrings.getInstance_0().EMPTY
        if JThrowable.any_pending and JThrowable.pending != null: break
        var clazz = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (clazz.getName_0() != null):
            className = clazz.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var message = self.logFormatUtil.getS_3(className, functionName, specialMessage)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (exception != null):
            self.logger.log_3(Level.SEVERE, message, exception)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.logger.log_2(Level.INFO, message)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

