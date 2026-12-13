# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name KeyboardActionScriptInput
extends BasicProfileActionScriptInput

const jinterfaces_KeyboardActionScriptInput = " KeyboardActionScriptInputInterface "
const jclassname_KeyboardActionScriptInput = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput"
var logUtil = null
var keyArray = null
var keyboardActionScriptInputJPanel = null
var press = false
var release = false
var delayBetweenKeys = 0
static var NAME = "Keyboard"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_KeyboardActionScriptInput():
    self.logUtil = LogUtil.getInstance_0()
    self.keyArray = [KeySingletonFactory.getInstance_1(KeyEvent.VK_0)]
    return self

func jinit_KeyboardActionScriptInput_1(node):
    super.jinit_BasicProfileActionScriptInput_2(KeyboardActionScriptInput.NAME, node)
    self.jfields_KeyboardActionScriptInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(KeyboardActionScriptInputData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNode != null):
        var nodeList = actionNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var childNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if J.d_startsWith_1(childNode.getNodeName_0(), KeyboardActionScriptInputData.KEY):
                    var keyString = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    vector.add_1(Integer.valueOf_1(keyString))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS) == 0):
                    var time = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setDelayBetweenKeys_1(J.d_intValue_0(Integer.valueOf_1(time)))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), KeyboardActionScriptInputData.PRESS) == 0):
                    var value = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setPress_1(Boolean.valueOf_1(value))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), KeyboardActionScriptInputData.RELEASE) == 0):
                    var value = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setRelease_1(Boolean.valueOf_1(value))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                else:
                    JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Input Unknown Node"))
                    return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        setKeyArray_1(vector.toArrayType_1(J.jnewarray(vector.size_0(), null)))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Input Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAllowsChildren_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ((not isPress_0()) and (not isRelease_0())):
        setNormal_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyboardActionScriptInputJPanel = KeyboardActionScriptInputJPanel.new().jinit_KeyboardActionScriptInputJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_KeyboardActionScriptInput_0():
    super.jinit_BasicProfileActionScriptInput_1(KeyboardActionScriptInput.NAME)
    self.jfields_KeyboardActionScriptInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ((not isPress_0()) and (not isRelease_0())):
        setNormal_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAllowsChildren_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTime_1(120)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyboardActionScriptInputJPanel = KeyboardActionScriptInputJPanel.new().jinit_KeyboardActionScriptInputJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getDelayBetweenKeys_0():
    return self.delayBetweenKeys

func setDelayBetweenKeys_1(delayBetweenKeys):
    self.delayBetweenKeys = delayBetweenKeys

func isPress_0():
    return self.press

func setPress_1(press):
    self.press = press

func isRelease_0():
    return self.release

func setRelease_1(release):
    self.release = release

func isNormal_0():
    return (isRelease_0() and isPress_0())

func setNormal_0():
    setPress_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRelease_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getKeyArray_0():
    return self.keyArray

func setKeyArray_1(keyArray):
    if (keyArray != null):
        self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstr(J.jlen(keyArray))), self, "setKeyArray")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyArray = keyArray

func showDialog_0():
    self.keyboardActionScriptInputJPanel.getKeyActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getText_0():
    return KeyboardActionScriptInput.getText_1(getKeyArray_0())

func setText_1(text):
    self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstrs(text)), self, "setText")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var integerArray = integerArrayValue_1(text)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setKeyArray_1(integerArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getText_1(integerArray):
    var index = 0
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while (index < J.jlen(integerArray)):
        var nextInteger = integerArray[index]
        if KeyUtil.isNormallyDisplayed_1(nextInteger):
            stringBuffer.append_1(KeyEvent.getKeyText_1(nextInteger))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            stringBuffer.append_1((J.jstrs((J.jstrs("&#") + J.jstr(nextInteger))) + J.jstrs(";")))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func integerArrayValue_1(text):
    self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstrs(text)), self, "integerArrayValue")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var index = 0
    while (index < J.s_length_0(text)):
        var aChar = J.s_charAt_1(text, index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (aChar == 38):
            if (J.s_charAt_1(text, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) == 35):
                var endIndex = J.s_indexOf_2(text, 59, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (endIndex != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    var nextCharString = J.s_substring_2(text, (((int(index + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), endIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    self.logUtil.putF_3((J.jstrs((J.jstrs(CommonLabels.getInstance_0().NEXT) + J.jstrs(" Char String: "))) + J.jstrs(nextCharString)), self, "integerArrayValue")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    vector.add_1(Integer.valueOf_1(J.s_substring_2(nextCharString, index, J.s_length_0(nextCharString))))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    index = (((int((((int(index + J.s_length_0(nextCharString)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    continue
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        vector.add_1(KeySingletonFactory.getHashtable_0().get_1(J.jstr(aChar)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var integerArray = vector.toArrayType_1(J.jnewarray(vector.size_0(), null))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return integerArray

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(getKeyArray_0())):
            hashMap.put_2((KeyboardActionScriptInputData.KEY + index), Integer.toString_1(getKeyArray_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS, Integer.toString_1(getDelayBetweenKeys_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(KeyboardActionScriptInputData.PRESS, Boolean.toString_1(isPress_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(KeyboardActionScriptInputData.RELEASE, Boolean.toString_1(isRelease_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(document, KeyboardActionScriptInputData.NAME, toHashMap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func process_1(frame):
    KeyboardInputAutomationProcessor.process_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func log_0():
    self.logUtil.putF_3(toString_0(), self, "log")
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(super.toString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Text: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" isPress: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isPress_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" isRelease: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isRelease_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Between Key Delay: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getDelayBetweenKeys_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

