# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
class_name TransformFactory
extends JObject

const jinterfaces_TransformFactory = " "
const jclassname_TransformFactory = "org.allbinary.logic.visual.transform.TransformFactory"
var logUtil = null
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_TransformFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformFactory()
    instance = value
    return value

static var jclinitstate_TransformFactory = false
static func jclinit_TransformFactory():
    if jclinitstate_TransformFactory:
        return
    jclinitstate_TransformFactory = true
    instance = TransformFactory.new().jinit_TransformFactory_0()

func jfields_TransformFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformFactory()
    return TransformFactory.instance

func jinit_TransformFactory_0():
    jclinit_TransformFactory()
    super.jinit_JObject_0()
    self.jfields_TransformFactory()
    pass
    return self

func getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface(abeClientInformation, viewName, ownerTransformInfoInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Creating Transform: ") + J.jstrs(viewName)), self, self.commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ownerTransformInfoHttpInterface = ownerTransformInfoInterface
        var transformInfoEntity = TransformInfoEntityBuilder.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoInterface = transformInfoEntity.get_3(viewName, ownerTransformInfoHttpInterface.getPropertiesHashMap_0(), ownerTransformInfoHttpInterface.getPageContext_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (transformInfoInterface == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View In DB: ") + J.jstrs(viewName))))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        transformInfoInterface.setChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Created Transform: ") + J.jstrs(viewName)), self, self.commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_AbeClientInformationInterface_HashMap_PageContext(abeClientInformation, propertiesHashMap, pageContext):
    while true:
        var transformInfoData = TransformInfoData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Creating Transform: ") + J.jstr(propertiesHashMap.get_1(transformInfoData.NAME))), self, self.commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoEntity = TransformInfoEntityBuilder.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoInterface = transformInfoEntity.get_3(propertiesHashMap.get_1(transformInfoData.NAME), propertiesHashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (transformInfoInterface != null):
            transformInfoInterface.override_1(propertiesHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            transformInfoInterface = TransformInfoHttpFactory.getInstance_2(propertiesHashMap, pageContext)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Created Transform: ") + J.jstr(propertiesHashMap.get_1(transformInfoData.NAME))), self, self.commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Failed To Get Instance: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(propertiesHashMap.get_1(TransformInfoData.getInstance_0().NAME))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("->TransformFactory")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2(abeClientInformation, transformInfoInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Creating Transform: ") + J.jstrs(transformInfoInterface.getName_0())), self, "getInstance(TransformInfoInterface)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Created Transform: ") + J.jstrs(transformInfoInterface.getName_0())), self, "getInstance(TransformInfoInterface)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(TransformInfoInterface)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

