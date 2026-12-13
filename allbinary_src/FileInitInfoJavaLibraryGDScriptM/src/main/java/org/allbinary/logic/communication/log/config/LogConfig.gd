# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
class_name LogConfig
extends JObject

const jinterfaces_LogConfig = " "
const jclassname_LogConfig = "org.allbinary.logic.communication.log.config.LogConfig"
var isEnabled = false
var name = null
var description = null
var path = null
var fileName = null

func jfields_LogConfig():
    return self

func jinit_LogConfig_4(aName, aDescription, aPath, aFileName):
    super.jinit_JObject_0()
    self.jfields_LogConfig()
    self.isEnabled = false
    self.name = aName
    self.description = aDescription
    self.path = aPath
    self.fileName = aFileName
    return self

func jinit_LogConfig_1(node):
    super.jinit_JObject_0()
    self.jfields_LogConfig()
    var enabledValueNode = DomSearchHelper.getNode_2(EntryData.getInstance_0().ENABLE, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var isEnabledString = DomNodeHelper.getTextNodeValue_1(enabledValueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isEnabled = BooleanUtil.getInstance_0().getFromString_1(isEnabledString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var logConfigData = LogConfigData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nameValueNode = DomSearchHelper.getNode_2(logConfigData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = DomNodeHelper.getTextNodeValue_1(nameValueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var descriptionValueNode = DomSearchHelper.getNode_2(logConfigData.DESCRIPTION, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.description = DomNodeHelper.getTextNodeValue_1(descriptionValueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var fileValueNode = DomSearchHelper.getNode_2(logConfigData.FILE, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileName = DomNodeHelper.getTextNodeValue_1(fileValueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func isEnabled_0():
    return self.isEnabled

func enable_0():
    self.isEnabled = true

func disable_0():
    self.isEnabled = false

func getDescription_0():
    return self.description

func getFileName_0():
    return self.fileName

func setName_1(value):
    self.name = value

func setDescription_1(value):
    self.description = value

func setPath_1(value):
    self.path = value

func setFileName_1(value):
    self.fileName = value

func getDoc_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PATH_GLOBALS.getInstance_0().INIT_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getFileName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var file = AbFile.createAbFile_1(J.d_toString_0(stringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DomDocumentHelper.create_1(AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func getTypeVector_0():
    var logKeyVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = getDoc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var logConfigTypesNodeList = document.getElementsByTagName_1(LogConfigTypesData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var logConfigTypesNode = logConfigTypesNodeList.item_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var logConfigTypeNodeVector = DomSearchHelper.getAllNodes_2(LogConfigTypeData.getInstance_0().NAME, logConfigTypesNode.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = logConfigTypeNodeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var node = logConfigTypeNodeVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var logType = LogConfigTypes.getInstance_1(node)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logKeyVector.add_1(logType)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return logKeyVector

