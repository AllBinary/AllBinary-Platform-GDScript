# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name ImageTypes
extends JObject

const jinterfaces_ImageTypes = " "
const jclassname_ImageTypes = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes"
var vector = null

func jfields_ImageTypes():
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_ImageTypes_0():
    super.jinit_JObject_0()
    self.jfields_ImageTypes()
    pass
    return self

func jinit_ImageTypes_1(node):
    super.jinit_JObject_0()
    self.jfields_ImageTypes()
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var childNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (J.d_compareTo_1(childNode.getNodeName_0(), ImageActionScriptOutputData.TYPE) == 0):
                var nextImageTypeString = DomNodeHelper.getTextNodeValue_1(childNode)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                getVector_0().add_1(InputImageType.getInstance_1(nextImageTypeString))
                if JThrowable.any_pending and JThrowable.pending != null: return self
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1("ImageTypes Unknown Node"))
                return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func valueOf_1(anyType):
    var imageTypes = ImageTypes.new().jinit_ImageTypes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(anyType)):
            var imageType = InputImageType.getInstance_1(anyType[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            imageTypes.getVector_0().add_1(imageType)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return imageTypes

func getVector_0():
    return self.vector

func toXmlNode_1(document):
    var newNode = document.createElement_1(ImageActionScriptOutputData.TYPES)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var imageType = self.vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            newNode.appendChild_1(ModDomHelper.createTextNode_3(document, ImageActionScriptOutputData.TYPE, imageType.getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newNode

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("ImageTypes: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var imageType = self.vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(imageType.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                stringBuffer.append_1(", ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

