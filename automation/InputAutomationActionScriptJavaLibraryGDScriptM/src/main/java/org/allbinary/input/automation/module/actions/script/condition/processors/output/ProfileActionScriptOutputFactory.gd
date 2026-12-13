# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name ProfileActionScriptOutputFactory
extends JObject

const jinterfaces_ProfileActionScriptOutputFactory = " "
const jclassname_ProfileActionScriptOutputFactory = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory"

func jfields_ProfileActionScriptOutputFactory():
    return self

func jinit_ProfileActionScriptOutputFactory_0():
    super.jinit_JObject_0()
    self.jfields_ProfileActionScriptOutputFactory()
    pass
    return self

static func getInstance_1(node):
    var profileActionScriptOutputInterface = null
    if (DomSearchHelper.getNodeNoThrow_2(ImageActionScriptOutputData.NAME, node.getChildNodes_0()) != null):
        profileActionScriptOutputInterface = ImageActionScriptOutput.new().jinit_ImageActionScriptOutput_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such ActionScript Output"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return profileActionScriptOutputInterface

