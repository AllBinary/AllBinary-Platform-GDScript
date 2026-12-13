# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name StoreTagWorkFlowFactory
extends JObject

const jinterfaces_StoreTagWorkFlowFactory = " "
const jclassname_StoreTagWorkFlowFactory = "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_StoreTagWorkFlowFactory()
    return instance
static func jset_instance(value):
    jclinit_StoreTagWorkFlowFactory()
    instance = value
    return value

static var jclinitstate_StoreTagWorkFlowFactory = false
static func jclinit_StoreTagWorkFlowFactory():
    if jclinitstate_StoreTagWorkFlowFactory:
        return
    jclinitstate_StoreTagWorkFlowFactory = true
    instance = StoreTagWorkFlowFactory.new().jinit_StoreTagWorkFlowFactory_0()

func jfields_StoreTagWorkFlowFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_StoreTagWorkFlowFactory()
    return StoreTagWorkFlowFactory.instance

func jinit_StoreTagWorkFlowFactory_0():
    jclinit_StoreTagWorkFlowFactory()
    super.jinit_JObject_0()
    self.jfields_StoreTagWorkFlowFactory()
    pass
    return self

func getInstance_3(abeClientInformation, propertiesHashMap, pageContext):
    while true:
        var workFlowClassName = propertiesHashMap.get_1(DynamicObjectData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Creating WorkFlow: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(workFlowClassName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("->")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_getClass_0(StoreTagWorkFlowFactory.instance).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var params = J.jnewarray(2, null)
        var classes = J.jnewarray(2, null)
        classes[0] = J.d_getClass_0(propertiesHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[1] = AbeFactory.getInstance_0().getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext")
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = propertiesHashMap
        params[1] = pageContext
        var jreturnN68800 = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, workFlowClassName, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68800
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var workFlowClassName = propertiesHashMap.get_1(DynamicObjectData.NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Error Creating WorkFlow: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(workFlowClassName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("->")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(StoreTagWorkFlowFactory.instance).getName_0())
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
            stringBuffer.append_1("Error Creating WorkFlow: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(workFlowClassName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("->")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(StoreTagWorkFlowFactory.instance).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

