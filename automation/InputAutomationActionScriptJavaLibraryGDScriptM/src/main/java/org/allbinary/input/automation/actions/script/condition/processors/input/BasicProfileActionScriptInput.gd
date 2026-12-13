# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name BasicProfileActionScriptInput
extends BasicProfileActionScriptProcessor

const jinterfaces_BasicProfileActionScriptInput = " ProfileActionScriptInputInterface "
const jclassname_BasicProfileActionScriptInput = "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput"
var logUtil = null
var inputRobotInterface = null
var time = 0

func jfields_BasicProfileActionScriptInput():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicProfileActionScriptInput_2(label, node):
    super.jinit_BasicProfileActionScriptProcessor_2(label, node)
    self.jfields_BasicProfileActionScriptInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstr(self.commonStrings.START) + J.jstrs(label)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(GenericProfileActionScriptInputData.TYPE, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inputTypeString = DomNodeHelper.getTextNodeValue_1(actionNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var timeNode = DomSearchHelper.getNodeNoThrow_2(GenericProfileActionScriptInputData.DELAY, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (timeNode != null):
        var delayString = DomNodeHelper.getTextNodeValue_1(timeNode)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        setTime_1(J.d_intValue_0(Integer.valueOf_1(delayString)))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        setTime_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setInputRobotInterface_1(InputRobotFactory.getInstance_0().get_1(inputTypeString))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicProfileActionScriptInput_1(label):
    super.jinit_BasicProfileActionScriptProcessor_1(label)
    self.jfields_BasicProfileActionScriptInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstr(self.commonStrings.START) + J.jstrs(label)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inputRobotFactory = InputRobotFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashtable = inputRobotFactory.get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var set = hashtable.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var iterator = set.iterator_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setInputRobotInterface_1(inputRobotFactory.get_1(iterator.next_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTime_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTime_0():
    return self.time

func setTime_1(time):
    self.time = time

func BasicProfileActionScriptInput_toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(GenericProfileActionScriptInputData.TYPE, getInputRobotInterface_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(GenericProfileActionScriptInputData.DELAY, Integer.toString_1(getTime_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = ModDomHelper.createNodeWithValueNodes_3(document, GenericProfileActionScriptInputData.NAME, BasicProfileActionScriptInput_toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func setInputRobotInterface_1(inputRobotInterface):
    self.inputRobotInterface = inputRobotInterface

func getInputRobotInterface_0():
    return self.inputRobotInterface

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(super.toString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Input Type: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (getInputRobotInterface_0() != null):
        stringBuffer.append_1(getInputRobotInterface_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        stringBuffer.append_1(StringUtil.getInstance_0().NULL_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Time: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(getTime_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

