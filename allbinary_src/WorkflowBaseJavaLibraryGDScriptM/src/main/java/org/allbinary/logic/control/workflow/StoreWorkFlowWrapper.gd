# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name StoreWorkFlowWrapper
extends WorkFlowWrapper

const jinterfaces_StoreWorkFlowWrapper = " "
const jclassname_StoreWorkFlowWrapper = "org.allbinary.logic.control.workflow.StoreWorkFlowWrapper"
var logUtil = null

func jfields_StoreWorkFlowWrapper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreWorkFlowWrapper_1(anyType):
    super.jinit_WorkFlowWrapper_1(anyType)
    self.jfields_StoreWorkFlowWrapper()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getStoreName_0():
    while true:
        var helperClass = J.d_getClass_0(getWorkFlowObject_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("getStoreName", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getWorkFlowObject_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Reflection Exception"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getStoreName()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1(error))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

