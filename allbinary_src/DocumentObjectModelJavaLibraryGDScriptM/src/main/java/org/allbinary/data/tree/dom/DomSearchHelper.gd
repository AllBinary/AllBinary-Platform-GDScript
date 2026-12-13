# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name DomSearchHelper
extends JObject

const jinterfaces_DomSearchHelper = " "
const jclassname_DomSearchHelper = "org.allbinary.data.tree.dom.DomSearchHelper"

func jfields_DomSearchHelper():
    return self

func jinit_DomSearchHelper_0():
    super.jinit_JObject_0()
    self.jfields_DomSearchHelper()
    pass
    return self

static func getNodeNoThrow_2(nodeName, nodeList):
    var numberOfNodes = nodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfNodes):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.d_compareTo_1(node.getNodeName_0(), nodeName) == 0):
                return node
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

static func getNode_2(nodeName, nodeList):
    var node = DomSearchHelper.getNodeNoThrow_2(nodeName, nodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (node != null):
        return node
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs(nodeName) + J.jstrs(" Node Not Found in search"))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getChildNodeList_2(nodeName, nodeList):
    var node = DomSearchHelper.getNode_2(nodeName, nodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node.getChildNodes_0()

static func getAllNodes_2(nodeName, nodeList):
    var vector = DomSearchHelper.getAllNodesNoThrow_2(nodeName, nodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (vector == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs(nodeName) + J.jstrs(" Node Not Found in search"))))
        return J.jnil()
    else:
        return vector
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getAllNodesNoThrow_2(nodeName, nodeList):
    var nodeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var numberOfNodes = nodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfNodes):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.d_compareTo_1(node.getNodeName_0(), nodeName) == 0):
                nodeVector.add_1(node)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return nodeVector

