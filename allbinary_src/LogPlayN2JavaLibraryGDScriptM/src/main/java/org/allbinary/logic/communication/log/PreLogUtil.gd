# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name PreLogUtil
extends JObject

const jinterfaces_PreLogUtil = " "
const jclassname_PreLogUtil = "org.allbinary.logic.communication.log.PreLogUtil"
static var LOG_SUCCESS = "org.allbinary: "
static func jget_LOG_SUCCESS():
    return LOG_SUCCESS
static func jset_LOG_SUCCESS(value):
    LOG_SUCCESS = value
    return value

func jfields_PreLogUtil():
    return self

func jinit_PreLogUtil_0():
    super.jinit_JObject_0()
    self.jfields_PreLogUtil()
    pass
    return self

static func put_3(specialMessage, anyType, functionName):
    var className = PreLogUtil.getClassName_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (className == null):
        className = CommonStrings.getInstance_0().EMPTY
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    className = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(className).append_1(CommonSeps.getInstance_0().FORWARD_SLASH).append_1(StringUtil.getInstance_0().toString_1(anyType)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var message = LogFormatUtil.getInstance_0().getS_3(className, functionName, specialMessage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    PlayN.getInstance_0().log_0().debug_1((J.jstrs(PreLogUtil.LOG_SUCCESS) + J.jstrs(message)))
    if JThrowable.any_pending and JThrowable.pending != null: return

static func putOE_4(specialMessage, anyType, functionName, exception):
    var className = PreLogUtil.getClassName_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (className == null):
        className = CommonStrings.getInstance_0().EMPTY
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    className = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(className).append_1(CommonSeps.getInstance_0().FORWARD_SLASH).append_1(StringUtil.getInstance_0().toString_1(anyType)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
    if JThrowable.any_pending and JThrowable.pending != null: return
    PlayN.getInstance_0().log_0().error_2((J.jstrs(PreLogUtil.LOG_SUCCESS) + J.jstrs(message)), exception)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func putS_3(specialMessage, className, functionName):
    var message = LogFormatUtil.getInstance_0().getS_3(className, functionName, specialMessage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    PlayN.getInstance_0().log_0().debug_1((J.jstrs(PreLogUtil.LOG_SUCCESS) + J.jstrs(message)))
    if JThrowable.any_pending and JThrowable.pending != null: return

static func putSE_4(specialMessage, className, functionName, exception):
    var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
    if JThrowable.any_pending and JThrowable.pending != null: return
    PlayN.getInstance_0().log_0().error_2((J.jstrs(PreLogUtil.LOG_SUCCESS) + J.jstrs(message)), exception)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getClassName_1(anyType):
    return JavaNative.junsupported("org.allbinary.logic.communication.log.PreLogUtil.getClassName", "L")

