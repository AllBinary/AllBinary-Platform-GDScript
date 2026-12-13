# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name LogUtil
extends JObject

const jinterfaces_LogUtil = " "
const jclassname_LogUtil = "org.allbinary.logic.communication.log.LogUtil"
var MESSAGE = "message"
var isFirstException = true
var timeDelayHelper = null
var abeClientInformation = null
var stringBuffer = null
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
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(200000)
    self.stringBuffer = StringMaker.new().jinit_StringMaker_0()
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
    if (log == null):
        return
    var specialMessage = log.getSpecialMessage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var anyType = log.getObject_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var functionName = log.getFunctionName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var exception = log.getThrowable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    put_4(specialMessage, anyType, functionName, exception)
    if JThrowable.any_pending and JThrowable.pending != null: return

func putF_3(specialMessage, anyType, functionName):
    pass

func putFS_3(specialMessage, className, functionName):
    pass

func put_4(specialMessage, anyType, functionName, exception):
    if (exception != null):
        if (J.s_compareTo_1(J.d_getClass_0(exception).getName_0(), J.jclassof("XmlRpcException").getName_0()) == 0):
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (J.s_compareTo_1(J.d_getClass_0(exception).getName_0(), J.jclassof("IOException").getName_0()) == 0):
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.isFirstException or self.timeDelayHelper.isTimeTNT_0()):
            var className = CommonStrings.getInstance_0().EMPTY
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.isFirstException = false
            if ((anyType != null) and (J.d_getClass_0(anyType).getName_0() != null)):
                className = J.jnewstring(J.d_getClass_0(anyType).getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
            if JThrowable.any_pending and JThrowable.pending != null: return
            while true:
                System.out.println_1("Eeeek")
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (self.abeClientInformation == null):
                    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                    break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var hashtable = self.abeClientInformation.toHashtable_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.stringBuffer.delete_2(0, self.stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.stringBuffer.append_1(message)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.stringBuffer.append_1(SpecialMessageUtil.getInstance_0().get_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                hashtable.put_2(self.MESSAGE, J.d_toString_0(self.stringBuffer))
                if JThrowable.any_pending and JThrowable.pending != null: break
                XmlRpcRemoteLogClient.new().jinit_XmlRpcRemoteLogClient_1(self.abeClientInformation).get_1(hashtable)
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null:
                var e = JThrowable.take()
                System.out.println_1("Exception")
                if JThrowable.any_pending and JThrowable.pending != null: return
                e.printStackTrace_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

