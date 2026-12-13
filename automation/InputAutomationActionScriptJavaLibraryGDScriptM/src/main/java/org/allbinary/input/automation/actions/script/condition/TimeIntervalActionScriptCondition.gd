# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name TimeIntervalActionScriptCondition
extends BasicProfileActionScriptCondition

const jinterfaces_TimeIntervalActionScriptCondition = " TimeIntervalActionScriptConditionInterface "
const jclassname_TimeIntervalActionScriptCondition = "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition"
var logUtil = null
var timeIntervalActionScriptConditionJPanel = null
var timeHelper = null
static var NAME = "Time Interval"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_TimeIntervalActionScriptCondition():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TimeIntervalActionScriptCondition_1(node):
    super.jinit_BasicProfileActionScriptCondition_2(TimeIntervalActionScriptCondition.NAME, node)
    self.jfields_TimeIntervalActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(TimeIntervalActionScriptConditionData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNode != null):
        var nodeList = actionNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var childNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if (J.d_compareTo_1(childNode.getNodeName_0(), TimeIntervalActionScriptConditionData.TIME) == 0):
                    var interval = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setTimeDelayHelper_1(TimeDelayHelper.new().jinit_TimeDelayHelper_1(Integer.valueOf_1(interval)))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                else:
                    JThrowable.jraise(Exception.new().jinit_Exception_1("Time Interval Action Script Condition Unknown Node"))
                    return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Time Interval Action Script Condition Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TimeIntervalActionScriptCondition_0():
    super.jinit_BasicProfileActionScriptCondition_1(TimeIntervalActionScriptCondition.NAME)
    self.jfields_TimeIntervalActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTimeDelayHelper_1(TimeDelayHelper.new().jinit_TimeDelayHelper_1(0))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.timeIntervalActionScriptConditionJPanel = TimeIntervalActionScriptConditionJPanel.new().jinit_TimeIntervalActionScriptConditionJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func showDialog_0():
    self.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(TimeIntervalActionScriptConditionData.TIME, Integer.toString_1(self.timeHelper.delay))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(document, TimeIntervalActionScriptConditionData.NAME, toHashMap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func log_0():
    self.logUtil.putF_3((J.jstrs("Time Interval: ") + J.jstr(self.timeHelper.delay)), self, "log")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTimeDelayHelper_0():
    return self.timeHelper

func setTimeDelayHelper_1(timeHelper):
    self.timeHelper = timeHelper

func shouldProcess_1(frame):
    var timeHelper = getTimeDelayHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if timeHelper.isTimeTNT_0():
        timeHelper.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return super.shouldProcess_1(frame)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

