# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name ProfileActionScriptConditionFactory
extends JObject

const jinterfaces_ProfileActionScriptConditionFactory = " "
const jclassname_ProfileActionScriptConditionFactory = "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory"

func jfields_ProfileActionScriptConditionFactory():
    return self

func jinit_ProfileActionScriptConditionFactory_0():
    super.jinit_JObject_0()
    self.jfields_ProfileActionScriptConditionFactory()
    pass
    return self

static func getInstance_1(node):
    var profileActionScriptConditionInterface = null
    if (DomSearchHelper.getNodeNoThrow_2(ColorAtActionScriptConditionData.NAME, node.getChildNodes_0()) != null):
        profileActionScriptConditionInterface = ColorAtActionScriptCondition.new().jinit_ColorAtActionScriptCondition_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif (DomSearchHelper.getNodeNoThrow_2(TimeIntervalActionScriptConditionData.NAME, node.getChildNodes_0()) != null):
        profileActionScriptConditionInterface = TimeIntervalActionScriptCondition.new().jinit_TimeIntervalActionScriptCondition_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif (DomSearchHelper.getNodeNoThrow_2(AlwaysActionScriptConditionData.NAME, node.getChildNodes_0()) != null):
        profileActionScriptConditionInterface = AlwaysActionScriptCondition.new().jinit_AlwaysActionScriptCondition_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return profileActionScriptConditionInterface

