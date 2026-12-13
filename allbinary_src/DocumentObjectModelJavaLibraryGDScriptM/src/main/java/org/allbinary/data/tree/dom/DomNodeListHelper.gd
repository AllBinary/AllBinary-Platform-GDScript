# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name DomNodeListHelper
extends JObject

const jinterfaces_DomNodeListHelper = " "
const jclassname_DomNodeListHelper = "org.allbinary.data.tree.dom.DomNodeListHelper"

func jfields_DomNodeListHelper():
    return self

func jinit_DomNodeListHelper_0():
    super.jinit_JObject_0()
    self.jfields_DomNodeListHelper()
    return self

static func getVector_1(nodeList):
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = nodeList.getLength_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            vector.add_1(DomNodeHelper.getTextNodeValue_1(nodeList.item_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

