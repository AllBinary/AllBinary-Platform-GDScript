# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoPropertiesFactory
extends JObject

const jinterfaces_TransformInfoPropertiesFactory = " "
const jclassname_TransformInfoPropertiesFactory = "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoPropertiesFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoPropertiesFactory()
    instance = value
    return value

static var jclinitstate_TransformInfoPropertiesFactory = false
static func jclinit_TransformInfoPropertiesFactory():
    if jclinitstate_TransformInfoPropertiesFactory:
        return
    jclinitstate_TransformInfoPropertiesFactory = true
    instance = TransformInfoPropertiesFactory.new().jinit_TransformInfoPropertiesFactory_0()

func jfields_TransformInfoPropertiesFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformInfoPropertiesFactory()
    return TransformInfoPropertiesFactory.instance

func jinit_TransformInfoPropertiesFactory_0():
    jclinit_TransformInfoPropertiesFactory()
    super.jinit_JObject_0()
    self.jfields_TransformInfoPropertiesFactory()
    pass
    return self

func getInstance_1(node):
    var transformInfoChildNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attributes = node.getAttributes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attrNode = attributes.getNamedItem_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var name = attrNode.getValue_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs((J.jstrs(CommonLabels.getInstance_0().NEXT) + J.jstrs(" View Name: "))) + J.jstrs(name)), self, "toTransformInfoPropertiesHashMap()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var labelNode = DomSearchHelper.getNodeNoThrow_2(transformInfoData.LABEL, transformInfoChildNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var label = DomNodeHelper.getTextNodesValue_1(labelNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (label == null):
        label = name
    var descriptionNode = DomSearchHelper.getNode_2(transformInfoData.DESCRIPTION, transformInfoChildNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var description = DomNodeHelper.getTextNodesValue_1(descriptionNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var objectFileNode = DomSearchHelper.getNode_2(transformInfoData.OBJECTFILENAME, transformInfoChildNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var objectFileName = DomNodeHelper.getTextNodeValue_1(objectFileNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var objectConfigFileNode = DomSearchHelper.getNode_2(transformInfoData.OBJECTCONFIGFILENAME, transformInfoChildNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var objectConfigFileName = DomNodeHelper.getTextNodeValue_1(objectConfigFileNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var templateFileNode = DomSearchHelper.getNode_2(transformInfoData.TEMPLATEFILENAME, transformInfoChildNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var templateFileName = DomNodeHelper.getTextNodeValue_1(templateFileNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoProperties = TransformInfoProperties.new().jinit_TransformInfoProperties_6(name, label, description, objectFileName, objectConfigFileName, templateFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return transformInfoProperties

