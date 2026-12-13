# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name LogUtil
extends JObject

const jinterfaces_LogUtil = " "
const jclassname_LogUtil = "org.allbinary.logic.communication.log.LogUtil"
var logFormatUtil = null
var LABEL = "org.allbinary"
var LOG_SUCCESS = "org.allbinary: "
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

func putL_1(log):
    var specialMessage = log.getSpecialMessage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var anyType = log.getObject_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var functionName = log.getFunctionName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var exception = log.getThrowable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (log != null):
        put_4(specialMessage, anyType, functionName, exception)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func putF_3(specialMessage, anyType, functionName):
    pass

func putFS_3(specialMessage, className, functionName):
    pass

func put_4(specialMessage, anyType, functionName, exception):
    var className = self.LABEL
    className = J.d_getClass_0(anyType).getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var message = self.logFormatUtil.get_4(className, functionName, specialMessage, exception)
    if JThrowable.any_pending and JThrowable.pending != null: return
    android.util.Log.i_2(self.LABEL, (J.jstrs(self.LOG_SUCCESS) + J.jstrs(message)))
    if JThrowable.any_pending and JThrowable.pending != null: return

