# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name ImageActionScriptOutput
extends BasicProfileActionScriptOutput

const jinterfaces_ImageActionScriptOutput = " ImageActionScriptOutputInterface "
const jclassname_ImageActionScriptOutput = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput"
var logUtil = null
var saved = false
var display = false
var imageTypes = null
var actionScriptOutputJPanel = null
static var NAME = "Captures"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_ImageActionScriptOutput():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ImageActionScriptOutput_1(node):
    super.jinit_BasicProfileActionScriptOutput_2(ImageActionScriptOutput.NAME, node)
    self.jfields_ImageActionScriptOutput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(ImageActionScriptOutputData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNode != null):
        var nodeList = actionNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var childNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if (J.d_compareTo_1(childNode.getNodeName_0(), ImageActionScriptOutputData.SAVE) == 0):
                    var booleanString = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setSaved_1(J.d_booleanValue_0(booleanString))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ImageActionScriptOutputData.DISPLAY) == 0):
                    var booleanString = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setSaved_1(J.d_booleanValue_0(booleanString))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ImageActionScriptOutputData.TYPES) == 0):
                    setImageTypes_1(ImageTypes.new().jinit_ImageTypes_1(childNode))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                else:
                    JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Output Unknown Node"))
                    return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Output Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAllowsChildren_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.actionScriptOutputJPanel = ImageActionScriptOutputJPanel.new().jinit_ImageActionScriptOutputJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ImageActionScriptOutput_0():
    super.jinit_BasicProfileActionScriptOutput_1(ImageActionScriptOutput.NAME)
    self.jfields_ImageActionScriptOutput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setImageTypes_1(ImageTypes.new().jinit_ImageTypes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAllowsChildren_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.actionScriptOutputJPanel = ImageActionScriptOutputJPanel.new().jinit_ImageActionScriptOutputJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getActionScriptOutputJPanel_0():
    return self.actionScriptOutputJPanel

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ImageActionScriptOutputData.DISPLAY, Boolean.toString_1(isDisplay_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ImageActionScriptOutputData.SAVE, Boolean.toString_1(isSaved_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newNode = ModDomHelper.createNodeWithValueNodes_3(document, ImageActionScriptOutputData.NAME, toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newNode.appendChild_1(getImageTypes_0().toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(newNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func process_1(frame):
    ImageActionScriptOutputProcessor.process_2(self, frame)
    if JThrowable.any_pending and JThrowable.pending != null: return

func showDialog_0():
    self.actionScriptOutputJPanel.getCapturedImageActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSaved_0():
    return self.saved

func setSaved_1(saved):
    self.saved = saved

func isDisplay_0():
    return self.display

func setDisplay_1(display):
    self.display = display

func future_toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Is Save: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isSaved_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Is Display: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isDisplay_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getImageTypes_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func log_0():
    self.logUtil.putF_3(future_toString_0(), self, "log")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageTypes_0():
    return self.imageTypes

func setImageTypes_1(imageTypes):
    self.imageTypes = imageTypes

