# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name ProfileActionScriptInputFactory
extends JObject

const jinterfaces_ProfileActionScriptInputFactory = " "
const jclassname_ProfileActionScriptInputFactory = "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory"

func jfields_ProfileActionScriptInputFactory():
    return self

func jinit_ProfileActionScriptInputFactory_0():
    super.jinit_JObject_0()
    self.jfields_ProfileActionScriptInputFactory()
    pass
    return self

static func getInstance_1(node):
    var profileActionScriptInputInterface = null
    if (DomSearchHelper.getNodeNoThrow_2(KeyboardActionScriptInputData.NAME, node.getChildNodes_0()) != null):
        profileActionScriptInputInterface = KeyboardActionScriptInput.new().jinit_KeyboardActionScriptInput_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif (DomSearchHelper.getNodeNoThrow_2(MouseActionScriptInputData.NAME, node.getChildNodes_0()) != null):
        profileActionScriptInputInterface = MouseActionScriptInput.new().jinit_MouseActionScriptInput_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such ActionScript Input"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return profileActionScriptInputInterface

