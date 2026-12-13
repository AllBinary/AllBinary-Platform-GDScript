# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template
class_name TransformTemplateFactory
extends JObject

const jinterfaces_TransformTemplateFactory = " "
const jclassname_TransformTemplateFactory = "org.allbinary.logic.visual.transform.template.TransformTemplateFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformTemplateFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformTemplateFactory()
    instance = value
    return value

static var jclinitstate_TransformTemplateFactory = false
static func jclinit_TransformTemplateFactory():
    if jclinitstate_TransformTemplateFactory:
        return
    jclinitstate_TransformTemplateFactory = true
    instance = TransformTemplateFactory.new().jinit_TransformTemplateFactory_0()

func jfields_TransformTemplateFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformTemplateFactory()
    return TransformTemplateFactory.instance

func jinit_TransformTemplateFactory_0():
    jclinit_TransformTemplateFactory()
    super.jinit_JObject_0()
    self.jfields_TransformTemplateFactory()
    pass
    return self

func getInstance_4(abeClientInformation, templateName, propertiesHashMap, pageContext):
    while true:
        var transformInfoEntity = TransformInfoEntityBuilder.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoInterface = transformInfoEntity.get_3(templateName, propertiesHashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67923 = TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67923
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed To Get Instance"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4((J.jstrs((J.jstrs(error) + J.jstrs(templateName))) + J.jstrs("->TemplateFactory")), self, "getInstance(viewName, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

