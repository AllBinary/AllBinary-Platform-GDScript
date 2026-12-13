# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name AlwaysActionScriptCondition
extends BasicProfileActionScriptCondition

const jinterfaces_AlwaysActionScriptCondition = " AlwaysActionScriptConditionInterface "
const jclassname_AlwaysActionScriptCondition = "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition"
var logUtil = null
var alwaysActionScriptConditionJPanel = null
var isOn = false
static var NAME = "Always On/Off"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_AlwaysActionScriptCondition():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AlwaysActionScriptCondition_1(node):
    super.jinit_BasicProfileActionScriptCondition_2(AlwaysActionScriptCondition.NAME, node)
    self.jfields_AlwaysActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(AlwaysActionScriptConditionData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNode != null):
        var nodeList = actionNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var childNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if (J.d_compareTo_1(childNode.getNodeName_0(), AlwaysActionScriptConditionData.IS_ON) == 0):
                    var booleanString = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setIsOn_1(J.d_booleanValue_0(booleanString))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                else:
                    JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Condition Unknown Node"))
                    return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Condition Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AlwaysActionScriptCondition_0():
    super.jinit_BasicProfileActionScriptCondition_1(AlwaysActionScriptCondition.NAME)
    self.jfields_AlwaysActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.alwaysActionScriptConditionJPanel = AlwaysActionScriptConditionJPanel.new().jinit_AlwaysActionScriptConditionJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isIsOn_0():
    return self.isOn

func setIsOn_1(isOn):
    self.isOn = isOn

func showDialog_0():
    self.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(AlwaysActionScriptConditionData.IS_ON, Boolean.toString_1(isIsOn_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(document, AlwaysActionScriptConditionData.NAME, toHashMap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func shouldProcess_1(frame):
    if isIsOn_0():
        return super.shouldProcess_1(frame)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func log_0():
    self.logUtil.putF_3((J.jstrs("Is On: ") + J.jstr(isIsOn_0())), self, "log")
    if JThrowable.any_pending and JThrowable.pending != null: return

