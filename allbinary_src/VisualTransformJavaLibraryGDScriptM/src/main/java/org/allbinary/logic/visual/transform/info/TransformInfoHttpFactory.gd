# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpFactory
extends JObject

const jinterfaces_TransformInfoHttpFactory = " "
const jclassname_TransformInfoHttpFactory = "org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory"

func jfields_TransformInfoHttpFactory():
    return self

func jinit_TransformInfoHttpFactory_0():
    super.jinit_JObject_0()
    self.jfields_TransformInfoHttpFactory()
    pass
    return self

static func getInstance_2(propertiesHashMap, pageContext):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(propertiesHashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isEmpty_1(weblisketSession.getStoreName_0())):
            var storeFrontInterface = StoreFrontFactory.getInstance_1(weblisketSession.getStoreName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (storeFrontInterface != null):
                var jreturnN68164 = TransformInfoHttpStore.new().jinit_TransformInfoHttpStore_3(storeFrontInterface, propertiesHashMap, pageContext)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68164
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No StoreFront with: ") + J.jstr(weblisketSession.getStoreName_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var jreturnN67973 = TransformInfoHttpContext.new().jinit_TransformInfoHttpContext_2(propertiesHashMap, pageContext)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN67973
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "TransformInfoFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

