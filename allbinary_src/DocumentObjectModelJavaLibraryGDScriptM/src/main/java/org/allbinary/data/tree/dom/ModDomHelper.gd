# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name ModDomHelper
extends JObject

const jinterfaces_ModDomHelper = " "
const jclassname_ModDomHelper = "org.allbinary.data.tree.dom.ModDomHelper"

func jfields_ModDomHelper():
    return self

func jinit_ModDomHelper_0():
    super.jinit_JObject_0()
    self.jfields_ModDomHelper()
    pass
    return self

static func createTextNode_3(document, name, text):
    var newValueNode = document.createElement_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newValueTextNode = document.createTextNode_1(text)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newValueNode.appendChild_1(newValueTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newValueNode

static func createValueNode_2(document, text):
    return ModDomHelper.createTextNode_3(document, DomData.jget_VALUE(), text)

static func createNameNode_2(document, text):
    return ModDomHelper.createTextNode_3(document, DomData.jget_NAME(), text)

static func createIndexNode_2(document, index):
    return ModDomHelper.createTextNode_3(document, DomData.jget_INDEX(), J.d_toString_0(index))

static func createNameValueNodes_4_Document_String_String_String(document, elementName, nameText, valueText):
    var newNode = document.createElement_1(elementName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newNode.appendChild_1(ModDomHelper.createNameNode_2(document, nameText))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newNode.appendChild_1(ModDomHelper.createValueNode_2(document, valueText))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newNode

static func createNameValueNodes_3_Document_String_String(document, elementNameAndNameText, valueText):
    var newNode = ModDomHelper.createNameValueNodes_4_Document_String_String_String(document, elementNameAndNameText, elementNameAndNameText, valueText)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newNode

static func createNameValueIndexNodes_4_Document_String_int_String(document, elementNameAndNameText, index, valueText):
    var newNode = ModDomHelper.createNameValueNodes_3_Document_String_String(document, elementNameAndNameText, valueText)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newNode.appendChild_1(ModDomHelper.createIndexNode_2(document, index))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newNode

static func createNameValueNodes_3_Document_String_HashMap(document, rootNode, hashMap):
    var node = document.createElement_1(rootNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNameValueNodes_3_Document_Node_HashMap(document, node, hashMap)

static func createNameValueNodes_3_Document_Node_HashMap(document, node, hashMap):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    if true:
        var i = 0
        while (i < size):
            var objectKey = keyArray[i]
            var name = objectKey
            var anyType = hashMap.get_1(objectKey)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (anyType == null):
                var value = stringUtil.EMPTY_STRING
                node.appendChild_1(ModDomHelper.createNameValueNodes_3_Document_String_String(document, name, value))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif (anyType is String):
                var value = stringUtil.getNonNull_1(anyType)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node.appendChild_1(ModDomHelper.createNameValueNodes_3_Document_String_String(document, name, value))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif J.jinstanceof(anyType, "HashMap"):
                node.appendChild_1(ModDomHelper.createNameValueNodes_3_Document_String_HashMap(document, name, hashMap))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("HashMap value is the wrong instance and is: ") + J.jstr(ClassUtil.viewAll_2(anyType, CommonSeps.getInstance_0().NEW_LINE)))))
                return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

static func createNameValueNodes_4_Document_String_String_BasicArrayList(document, rootNodeName, duplicateNodeName, valueVector):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = document.createElement_1(rootNodeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = valueVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var value = stringUtil.getNonNull_1(valueVector.get_1(i))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueNodes_3_Document_String_String(document, duplicateNodeName, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

static func createNameValueIndexNodes_4_Document_String_String_BasicArrayList(document, rootNodeName, duplicateNodeName, valueVector):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = document.createElement_1(rootNodeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = valueVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var value = stringUtil.getNonNull_1(valueVector.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueIndexNodes_4_Document_String_int_String(document, duplicateNodeName, index, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

static func createNodeWithValueNodes_3_Document_String_HashMap(document, rootNode, hashMap):
    var node = document.createElement_1(rootNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNodeWithValueNodes_3_Document_Node_HashMap(document, node, hashMap)

static func createNodeWithValueNodes_3_Document_Node_HashMap(document, node, hashMap):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    if true:
        var i = 0
        while (i < size):
            var name = keyArray[i]
            var anyType = hashMap.get_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var value = stringUtil.getNonNull_1(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createTextNode_3(document, name, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

