# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template.objectConfig
class_name NoTemplateTransformInfoObjectConfig
extends TransformInfoObjectConfig

const jinterfaces_NoTemplateTransformInfoObjectConfig = " "
const jclassname_NoTemplateTransformInfoObjectConfig = "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig"
var logUtil = null

func jfields_NoTemplateTransformInfoObjectConfig():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NoTemplateTransformInfoObjectConfig_1(transformInfoInterface):
    super.jinit_TransformInfoObjectConfig_1(transformInfoInterface)
    self.jfields_NoTemplateTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_NoTemplateTransformInfoObjectConfig_2(transformInfoInterface, document):
    super.jinit_TransformInfoObjectConfig_2(transformInfoInterface, document)
    self.jfields_NoTemplateTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_NoTemplateTransformInfoObjectConfig_3(transformInfoInterface, name, type):
    super.jinit_TransformInfoObjectConfig_3(transformInfoInterface, name, type)
    self.jfields_NoTemplateTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func generate_1(objectConfigDocument):
    var docString = XmlDocumentHelper.toString_1(objectConfigDocument)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Initial ObjectConfig: ") + J.jstrs(docString)), self, "generate()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeName = getTransformInfoInterface_0().getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewName = getTransformInfoInterface_0().getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var VARKEY = TransformInfoObjectConfigData.getInstance_0().VARKEY
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2((J.jstrs(VARKEY) + J.jstr(StoreFrontData.getInstance_0().NAME)), storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2((J.jstrs(VARKEY) + J.jstr(TransformInfoData.getInstance_0().OWNER)), viewName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pageName = TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(getTransformInfoInterface_0().getName_0(), getTransformInfoInterface_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2((J.jstrs(VARKEY) + J.jstr(TransformInfoData.getInstance_0().PARTIAL)), pageName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var replace = Replace.new().jinit_Replace_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newObjectConfigDocument = DomDocumentHelper.create_1(replace.all_1(docString))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Final ObjectConfig: ") + J.jstrs(XmlDocumentHelper.toString_1(newObjectConfigDocument))), self, "generate()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newObjectConfigDocument

