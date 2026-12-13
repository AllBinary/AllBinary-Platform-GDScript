# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name WorkFlowWrapper
extends JObject

const jinterfaces_WorkFlowWrapper = " WorkFlowInterface "
const jclassname_WorkFlowWrapper = "org.allbinary.logic.control.workflow.WorkFlowWrapper"
var logUtil = null
var commonStrings = null
var anyType = null

func jfields_WorkFlowWrapper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_WorkFlowWrapper_1(anyType):
    super.jinit_JObject_0()
    self.jfields_WorkFlowWrapper()
    self.anyType = anyType
    return self

func getWorkFlowObject_0():
    return self.anyType

func getName_0():
    while true:
        var helperClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("getName", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Reflection Exception"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getName()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1(error))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getStoreName_0():
    while true:
        var helperClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("getStoreName", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Reflection Exception"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getStoreName()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1(error))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func process_0():
    while true:
        var helperClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.PROCESS, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Reflection Exception"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1(error))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

