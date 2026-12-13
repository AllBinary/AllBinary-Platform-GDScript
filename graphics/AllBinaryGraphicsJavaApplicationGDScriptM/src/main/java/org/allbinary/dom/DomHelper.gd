# Generated Code Do Not Modify
# package org.allbinary.dom
class_name DomHelper
extends JObject

const jinterfaces_DomHelper = " "
const jclassname_DomHelper = "org.allbinary.dom.DomHelper"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_DomHelper()
    return instance
static func jset_instance(value):
    jclinit_DomHelper()
    instance = value
    return value

static var jclinitstate_DomHelper = false
static func jclinit_DomHelper():
    if jclinitstate_DomHelper:
        return
    jclinitstate_DomHelper = true
    instance = DomHelper.new().jinit_DomHelper_0()

func jfields_DomHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_DomHelper()
    return DomHelper.instance

func jinit_DomHelper_0():
    jclinit_DomHelper()
    super.jinit_JObject_0()
    self.jfields_DomHelper()
    pass
    return self

func createDocument_0():
    while true:
        var factory = DocumentBuilderFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var builder = factory.newDocumentBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var document = builder.newDocument_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return document
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createDocument_1(xmlFile):
    while true:
        var factory = DocumentBuilderFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var builder = factory.newDocumentBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var document = builder.parse_1(xmlFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return document
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toString_1(document):
    while true:
        var domSource = DOMSource.new().jinit_DOMSource_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var byteArrayOutputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streamResult = StreamResult.new().jinit_StreamResult_1(byteArrayOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var copyTransformerFactory = TransformerFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var copyTransformer = copyTransformerFactory.newTransformer_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        copyTransformer.transform_2(domSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68237 = J.d_toString_0(byteArrayOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68237
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func save_2(file, document):
    while true:
        var copyTransformerFactory = TransformerFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var copyTransformer = copyTransformerFactory.newTransformer_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var domSource = DOMSource.new().jinit_DOMSource_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        file.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streamResult = StreamResult.new().jinit_StreamResult_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        copyTransformer.transform_2(domSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getChildNodeList_2(nodeName, nodeList):
    var numberOfNodes = nodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfNodes):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.d_compareTo_1(node.getNodeName_0(), nodeName) == 0):
                return node.getChildNodes_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs(nodeName) + J.jstrs(" Node Not Found"))))
    return J.jnil()

func getChildrenWithoutTextNodes_2(nodeName, nodeList):
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var childNodeList = getChildNodeList_2(nodeName, nodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var numberOfChildren = childNodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfChildren):
            var node = childNodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if not J.jsame(node.getNodeType_0(), JNode.TEXT_NODE):
                list.add_1(node)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return list

func getWithoutTextNodes_1(nodeList):
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var numberOfChildren = nodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfChildren):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if not J.jsame(node.getNodeType_0(), JNode.TEXT_NODE):
                list.add_1(node)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return list

func searchNodeList_2_String_NodeList(nodeName, nodeList):
    var numberOfNodes = nodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfNodes):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3((J.jstrs("NodeName: ") + J.jstr(node.getNodeName_0())), self, "searchNodeList")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.d_compareTo_1(node.getNodeName_0(), nodeName) == 0):
                return node
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs(nodeName) + J.jstrs(" Node Not Found in search"))))
    return J.jnil()

func searchNodeList_2_String_BasicArrayList(nodeName, nodeList):
    var numberOfNodes = nodeList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfNodes):
            var node = nodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3((J.jstrs("NodeName: ") + J.jstr(node.getNodeName_0())), self, "searchNodeList")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.d_compareTo_1(node.getNodeName_0(), nodeName) == 0):
                return node
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs(nodeName) + J.jstrs(" Node Not Found in search"))))
    return J.jnil()

