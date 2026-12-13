# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name DomNodeHelper
extends JObject

const jinterfaces_DomNodeHelper = " "
const jclassname_DomNodeHelper = "org.allbinary.data.tree.dom.DomNodeHelper"

func jfields_DomNodeHelper():
    return self

func jinit_DomNodeHelper_0():
    super.jinit_JObject_0()
    self.jfields_DomNodeHelper()
    pass
    return self

static func getFirstChildElement_1(parentNode):
    var node = parentNode.getFirstChild_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((node != null) and not J.jsame(node.getNodeType_0(), JNode.ELEMENT_NODE)):
        var nodeList = parentNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                node = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (node.getNodeType_0() == 1):
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

static func getTextNodeValue_1(node):
    var nodeTextNode = node.getFirstChild_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (nodeTextNode != null):
        return nodeTextNode.getNodeValue_0()
    else:
        return StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getTextNodeValue_2(nodeName, nodeList):
    var node = DomSearchHelper.getNode_2(nodeName, nodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return DomNodeHelper.getTextNodeValue_1(node)

static func getTextNodesValue_1(node):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var nodeTextNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(nodeTextNode.getNodeType_0(), JNode.TEXT_NODE):
                if (nodeTextNode != null):
                    stringBuffer.append_1(nodeTextNode.getNodeValue_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

