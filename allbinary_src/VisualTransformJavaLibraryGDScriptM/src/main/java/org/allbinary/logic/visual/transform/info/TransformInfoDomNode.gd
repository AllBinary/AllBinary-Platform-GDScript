# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoDomNode
extends JObject

const jinterfaces_TransformInfoDomNode = " "
const jclassname_TransformInfoDomNode = "org.allbinary.logic.visual.transform.info.TransformInfoDomNode"
var logUtil = null
var transformInfoInterface = null
var mappedName = null

func jfields_TransformInfoDomNode():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoDomNode_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_TransformInfoDomNode()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Constructing TransformInfo From TransformInfoDomNode: ") + J.jstr(node.getNodeName_0())), self, "TransformInfoDomNode(Node node)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var attributes = node.getAttributes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var attrNode = attributes.getNamedItem_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var name = attrNode.getValue_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (nodeList.getLength_0() > 1):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1("Constructing Complete TransformInfo Node For: ")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(" with ")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.appendint_1(nodeList.getLength_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(" children")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "TransformInfoObjectConfigComponent(Node node)")
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var objectFileNameNode = DomSearchHelper.getNode_2(transformInfoData.OBJECTFILENAME, nodeList)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var objectFileName = DomNodeHelper.getTextNodeValue_1(objectFileNameNode)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var objectConfigFileNameNode = DomSearchHelper.getNode_2(transformInfoData.OBJECTCONFIGFILENAME, nodeList)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var objectConfigFileName = DomNodeHelper.getTextNodeValue_1(objectConfigFileNameNode)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var templateFileNameNode = DomSearchHelper.getNode_2(transformInfoData.TEMPLATEFILENAME, nodeList)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var templateFileName = DomNodeHelper.getTextNodeValue_1(templateFileNameNode)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var dataFileNameNode = DomSearchHelper.getNode_2(transformInfoData.DATAFILENAME, nodeList)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var dataFileName = DomNodeHelper.getTextNodeValue_1(dataFileNameNode)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.transformInfoInterface = TransformInfo.new().jinit_TransformInfo_5(name, objectFileName, objectConfigFileName, templateFileName, dataFileName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1("Constructing Partial TransformInfo Node For: ")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(" with ")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.appendint_1(nodeList.getLength_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(" children")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "TransformInfoObjectConfigComponent(Node node)")
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.transformInfoInterface = TransformInfo.new().jinit_TransformInfo_1(name)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var templateAttrNode = attributes.getNamedItem_1(transformInfoData.MAPPED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (templateAttrNode != null):
        self.mappedName = templateAttrNode.getValue_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.mappedName = getTransformInfoInterface_0().getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoDomNode_1_TransformInfoInterface(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_TransformInfoDomNode()
    self.transformInfoInterface = transformInfoInterface
    self.mappedName = transformInfoInterface.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoDomNode_2_TransformInfoInterface_String(transformInfoInterface, mappedName):
    super.jinit_JObject_0()
    self.jfields_TransformInfoDomNode()
    self.transformInfoInterface = transformInfoInterface
    self.mappedName = mappedName
    return self

func jinit_TransformInfoDomNode_2_String_String(name, mappedName):
    super.jinit_JObject_0()
    self.jfields_TransformInfoDomNode()
    self.transformInfoInterface = TransformInfo.new().jinit_TransformInfo_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mappedName = mappedName
    return self

func getTransformInfoInterface_0():
    return self.transformInfoInterface

func getMappedName_0():
    return self.mappedName

func getReplaceKey_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("<transform:component name=\"")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("body")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\"/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var key = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Component Key: ") + J.jstrs(key)), self, "getReplaceKey()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return key

