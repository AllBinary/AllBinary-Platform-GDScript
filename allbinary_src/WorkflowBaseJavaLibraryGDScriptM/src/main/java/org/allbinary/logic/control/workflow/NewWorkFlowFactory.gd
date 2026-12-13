# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name NewWorkFlowFactory
extends JObject

const jinterfaces_NewWorkFlowFactory = " "
const jclassname_NewWorkFlowFactory = "org.allbinary.logic.control.workflow.NewWorkFlowFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_NewWorkFlowFactory()
    return instance
static func jset_instance(value):
    jclinit_NewWorkFlowFactory()
    instance = value
    return value

static var jclinitstate_NewWorkFlowFactory = false
static func jclinit_NewWorkFlowFactory():
    if jclinitstate_NewWorkFlowFactory:
        return
    jclinitstate_NewWorkFlowFactory = true
    instance = NewWorkFlowFactory.new().jinit_NewWorkFlowFactory_0()

func jfields_NewWorkFlowFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_NewWorkFlowFactory()
    return NewWorkFlowFactory.instance

func jinit_NewWorkFlowFactory_0():
    jclinit_NewWorkFlowFactory()
    super.jinit_JObject_0()
    self.jfields_NewWorkFlowFactory()
    pass
    return self

func getInstance_3(abeClientInformation, hashMap, pageContext):
    while true:
        var className = hashMap.get_1(DynamicObjectData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var params = J.jnewarray(2, null)
        var classes = J.jnewarray(2, null)
        classes[0] = J.d_getClass_0(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[1] = AbeFactory.getInstance_0().getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext")
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = hashMap
        params[1] = pageContext
        var anyType = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, className, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68566 = WorkFlowWrapper.new().jinit_WorkFlowWrapper_1(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68566
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getInstance(HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getInstance(HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2(abeClientInformation, className):
    while true:
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((className != null) and (J.s_compareTo_1(className, stringUtil.EMPTY_STRING) != 0)):
            var anyType = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, className, null, null)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN69398 = WorkFlowWrapper.new().jinit_WorkFlowWrapper_1(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN69398
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("No WorkFlow ClassName"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

