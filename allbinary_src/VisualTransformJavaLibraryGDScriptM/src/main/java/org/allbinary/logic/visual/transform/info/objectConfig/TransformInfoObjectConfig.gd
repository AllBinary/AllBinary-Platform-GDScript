# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
class_name TransformInfoObjectConfig
extends JObject

const jinterfaces_TransformInfoObjectConfig = " TransformInfoObjectConfigInterface "
const jclassname_TransformInfoObjectConfig = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"
var logUtil = null
var commonStrings = null
var ownerTransformInfoInterface = null
var document = null
var outputTypeName = null

func jfields_TransformInfoObjectConfig():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TransformInfoObjectConfig_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectConfig()
    self.ownerTransformInfoInterface = transformInfoInterface
    createDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("TransformInfo: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (self.ownerTransformInfoInterface != null):
            stringBuffer.append_1(self.ownerTransformInfoInterface.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
        else:
            stringBuffer.append_1("No Owner!?#@")
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("\nConstructed with document: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(toString_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "Constructor(TransformInfoInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoObjectConfig_2(transformInfoInterface, document):
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectConfig()
    self.ownerTransformInfoInterface = transformInfoInterface
    self.document = document
    var node = DomSearchHelper.getNodeNoThrow_2(OutputTypeData.getInstance_0().NAME, getRootNode_0().getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (node != null):
        setOutputTypeName_1(DomNodeHelper.getTextNodeValue_1(node))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("TransformInfo: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (self.ownerTransformInfoInterface != null):
            stringBuffer.append_1(self.ownerTransformInfoInterface.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
        else:
            stringBuffer.append_1("No Owner!?#@")
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("\nConstructed with document: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(toString_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "Constructor(TransformInfoInterface, Document)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoObjectConfig_3(transformInfoInterface, name, type):
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectConfig()
    self.ownerTransformInfoInterface = transformInfoInterface
    createDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var configNameAttr = self.document.createAttribute_1(TransformInfoObjectConfigData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    configNameAttr.setValue_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var objectConfigNode = self.document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    objectConfigNode.appendChild_1(configNameAttr)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("TransformInfo: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (self.ownerTransformInfoInterface != null):
            stringBuffer.append_1(self.ownerTransformInfoInterface.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
        else:
            stringBuffer.append_1("No Owner!?#@")
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("\nConstructed with document: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(toString_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "Constructor(TransformInfoInterface, name, type)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createDocument_0():
    self.document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectConfigNode = self.document.createElement_1(TransformInfoObjectConfigData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.document.appendChild_1(objectConfigNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTransformInfoInterface_0():
    return self.ownerTransformInfoInterface

func toXmlDoc_0():
    return self.document

func setDocument_1(document):
    self.document = document

func containsView_1(transformInfoInterface):
    var objectConfigNode = self.document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var viewNodeList = objectConfigNode.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var numberOfViews = viewNodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < numberOfViews):
            var viewNode = viewNodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var viewAttributes = viewNode.getAttributes_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var attrNode = viewAttributes.getNamedItem_1(TransformInfoData.getInstance_0().NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (J.s_compareTo_1(transformInfoInterface.getName_0(), attrNode.getValue_0()) == 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getTemplateAttributes_0():
    var componentNode = self.document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return componentNode.getAttributes_0()

func getName_0():
    var attrNode = getTemplateAttributes_0().getNamedItem_1(TransformInfoObjectConfigData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return attrNode.getValue_0()

func setName_1(name):
    var attrNode = getTemplateAttributes_0().getNamedItem_1(TransformInfoObjectConfigData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    attrNode.setValue_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNodeVector_1(nodeName):
    var componentsNodeList = self.document.getElementsByTagName_1(nodeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((componentsNodeList != null) and (componentsNodeList.getLength_0() > 0)):
        var viewNodeVector = DomSearchHelper.getAllNodes_2(TransformInfoData.getInstance_0().NAME, componentsNodeList.item_1(0).getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var numberOfViews = viewNodeVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Number Of ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(nodeName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" Nodes: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendint_1(numberOfViews)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "getNodeVector(nodename)")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return viewNodeVector
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BasicArrayListD.new().jinit_BasicArrayListD_0()

func getTransformDomNodes_1(nodeName):
    var viewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewNodeVector = getNodeVector_1(nodeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = viewNodeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var viewNode = viewNodeVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            viewVector.add_1(TransformInfoDomNode.new().jinit_TransformInfoDomNode_1(viewNode))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return viewVector

func getTransforms_1(nodeName):
    var viewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewNodeVector = getNodeVector_1(nodeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = viewNodeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var viewNode = viewNodeVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            viewVector.add_1(TransformInfoDomNode.new().jinit_TransformInfoDomNode_1(viewNode).getTransformInfoInterface_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return viewVector

func getTransformsGroup_1(group):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Started: ") + J.jstrs(group)), self, "getTransformsGroup()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var GROUP = TransformInfosData.getInstance_0().GROUP
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var componentsNodeList = self.document.getElementsByTagName_1(GROUP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((componentsNodeList != null) and (componentsNodeList.getLength_0() > 0)):
        var componentsNode = componentsNodeList.item_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var length = componentsNodeList.getLength_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < length):
                var node = componentsNodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var attributes = node.getAttributes_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var attrNode = attributes.getNamedItem_1(GROUP)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var value = attrNode.getValue_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (J.s_compareTo_1(value, group) == 0):
                    componentsNode = node
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var viewNodeVector = DomSearchHelper.getAllNodes_2(TransformInfoData.getInstance_0().NAME, componentsNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var numberOfViews = viewNodeVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Number Of Nodes: ") + J.jstr(numberOfViews)), self, "getTransformsGroup()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var size = viewNodeVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size):
                var viewNode = viewNodeVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                viewVector.add_1(TransformInfoDomNode.new().jinit_TransformInfoDomNode_1(viewNode))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            if (componentsNodeList == null):
                self.logUtil.putF_3("Number Of Nodes: NULL", self, "getTransformsGroup()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                self.logUtil.putF_3("Number Of Nodes: 0", self, "getTransformsGroup()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return viewVector

func getTransformDomNodes_0():
    return getTransformDomNodes_1(TransformInfosData.getInstance_0().GROUP)

func getTransforms_0():
    return getTransforms_1(TransformInfosData.getInstance_0().NAME)

func getGroupTransforms_0():
    return getTransforms_1(TransformInfosData.getInstance_0().GROUP)

func getParentTransforms_0():
    return getTransforms_1(TransformInfoData.getInstance_0().PARENT)

func getRootNode_0():
    return self.document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0)

func setOutputTypeName_1(outputTypeName):
    self.outputTypeName = outputTypeName

func getOutputTypeName_0():
    return self.outputTypeName

func getInputOutputTypeName_0():
    var node = DomSearchHelper.getNode_2(InputOutputTypeData.getInstance_0().NAME, getRootNode_0().getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return DomNodeHelper.getTextNodeValue_1(node)

func getInputOutputTypeFile_0():
    var node = DomSearchHelper.getNode_2(InputOutputTypeData.getInstance_0().FILE, getRootNode_0().getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return DomNodeHelper.getTextNodeValue_1(node)

func getImportUriPath_0():
    var node = DomSearchHelper.getNode_2(XslData.getInstance_0().ROOT_IMPORT_URI, getRootNode_0().getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return DomNodeHelper.getTextNodeValue_1(node)

func toString_0():
    while true:
        if (self.document != null):
            var jreturnN75387 = XmlDocumentHelper.toString_1(self.document)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN75387
        else:
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.putF_3("DOM Document error", self, self.commonStrings.TOSTRING)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

