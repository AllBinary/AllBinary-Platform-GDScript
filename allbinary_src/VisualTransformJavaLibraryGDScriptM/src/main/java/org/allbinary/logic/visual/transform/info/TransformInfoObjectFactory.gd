# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoObjectFactory
extends JObject

const jinterfaces_TransformInfoObjectFactory = " "
const jclassname_TransformInfoObjectFactory = "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoObjectFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoObjectFactory()
    instance = value
    return value

static var jclinitstate_TransformInfoObjectFactory = false
static func jclinit_TransformInfoObjectFactory():
    if jclinitstate_TransformInfoObjectFactory:
        return
    jclinitstate_TransformInfoObjectFactory = true
    instance = TransformInfoObjectFactory.new().jinit_TransformInfoObjectFactory_0()

func jfields_TransformInfoObjectFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformInfoObjectFactory()
    return TransformInfoObjectFactory.instance

func jinit_TransformInfoObjectFactory_0():
    jclinit_TransformInfoObjectFactory()
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectFactory()
    pass
    return self

func getInstance_2(abeClientInformation, transformInfoInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3((J.jstrs("Creating View: ") + J.jstrs(transformInfoInterface.getName_0())), self, commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var params = J.jnewarray(1, null)
        var classes = J.jnewarray(1, null)
        classes[0] = J.jclassof("TransformInfoInterface")
        params[0] = transformInfoInterface
        var anyType = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, transformInfoInterface.getObjectFile_0(), classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (anyType == null):
            if (transformInfoInterface != null):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nNo Such View Name: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(transformInfoInterface.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nNo Such View Object: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(transformInfoInterface.getObjectFile_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
                break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1("No Such View Object since transformInfo is null"))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        var error = "Failed To Get Instance: "
        if (transformInfoInterface != null):
            error = (J.jstrs(error) + J.jstrs(transformInfoInterface.getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(error, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed To Get Instance: "
        if (transformInfoInterface != null):
            error = (J.jstrs(error) + J.jstrs(transformInfoInterface.getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(error, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

