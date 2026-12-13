# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template.objectConfig
class_name InsertTemplateCustomizerTransformInfoObjectConfig
extends NoTemplateTransformInfoObjectConfig

const jinterfaces_InsertTemplateCustomizerTransformInfoObjectConfig = " "
const jclassname_InsertTemplateCustomizerTransformInfoObjectConfig = "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig"
var logUtil = null

func jfields_InsertTemplateCustomizerTransformInfoObjectConfig():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InsertTemplateCustomizerTransformInfoObjectConfig_1(transformInfoInterface):
    super.jinit_NoTemplateTransformInfoObjectConfig_1(transformInfoInterface)
    self.jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(transformInfoInterface, document):
    super.jinit_NoTemplateTransformInfoObjectConfig_2(transformInfoInterface, document)
    self.jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InsertTemplateCustomizerTransformInfoObjectConfig_3(transformInfoInterface, name, type):
    super.jinit_NoTemplateTransformInfoObjectConfig_3(transformInfoInterface, name, type)
    self.jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_1(aParentViewName):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Setting: ") + J.jstrs(aParentViewName)), self, "set()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var document = toXmlDoc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var parentComponentsNodeList = document.getElementsByTagName_1(TransformInfosData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((parentComponentsNodeList != null) and (parentComponentsNodeList.getLength_0() > 0)):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Replacing", self, "set()")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var componentNode = parentComponentsNodeList.item_1(0).getChildNodes_0().item_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (componentNode != null):
            document.removeChild_1(componentNode)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        parentComponentsNodeList.item_1(0).appendChild_1(TransformInfoDomNodeView.new().jinit_TransformInfoDomNodeView_1(aParentViewName).toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Setting", self, "set()")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var objectConfigNode = document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var parentComponentsNode = document.createElement_1(TransformInfosData.getInstance_0().NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        objectConfigNode.appendChild_1(parentComponentsNode)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var transformInfoDomNodeView = TransformInfoDomNodeView.new().jinit_TransformInfoDomNodeView_1(aParentViewName)
        if JThrowable.any_pending and JThrowable.pending != null: return
        parentComponentsNode.appendChild_1(transformInfoDomNodeView.toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

