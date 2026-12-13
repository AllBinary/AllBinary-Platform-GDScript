# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name TagWorkFlowFactory
extends JObject

const jinterfaces_TagWorkFlowFactory = " "
const jclassname_TagWorkFlowFactory = "org.allbinary.logic.control.workflow.TagWorkFlowFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TagWorkFlowFactory()
    return instance
static func jset_instance(value):
    jclinit_TagWorkFlowFactory()
    instance = value
    return value

static var jclinitstate_TagWorkFlowFactory = false
static func jclinit_TagWorkFlowFactory():
    if jclinitstate_TagWorkFlowFactory:
        return
    jclinitstate_TagWorkFlowFactory = true
    instance = TagWorkFlowFactory.new().jinit_TagWorkFlowFactory_0()

func jfields_TagWorkFlowFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TagWorkFlowFactory()
    return TagWorkFlowFactory.instance

func jinit_TagWorkFlowFactory_0():
    jclinit_TagWorkFlowFactory()
    super.jinit_JObject_0()
    self.jfields_TagWorkFlowFactory()
    pass
    return self

func getInstance_3(abeClientInformation, propertiesHashMap, pageContext):
    while true:
        var workFlowClassName = propertiesHashMap.get_1(DynamicObjectData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var params = J.jnewarray(2, null)
        var classes = J.jnewarray(2, null)
        classes[0] = J.d_getClass_0(propertiesHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[1] = AbeFactory.getInstance_0().getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext")
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = propertiesHashMap
        params[1] = pageContext
        var jreturnN68469 = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, workFlowClassName, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68469
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var workFlowClassName = propertiesHashMap.get_1(DynamicObjectData.NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Failed To Get Instance: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(workFlowClassName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("->")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(TagWorkFlowFactory.instance).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var workFlowClassName = propertiesHashMap.get_1(DynamicObjectData.NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Failed To Get Instance: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(workFlowClassName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("->")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(TagWorkFlowFactory.instance).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

