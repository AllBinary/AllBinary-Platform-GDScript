# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name BasicProfileActionScriptOutput
extends BasicProfileActionScriptProcessor

const jinterfaces_BasicProfileActionScriptOutput = " ProfileActionScriptOutputInterface "
const jclassname_BasicProfileActionScriptOutput = "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput"

func jfields_BasicProfileActionScriptOutput():
    return self

func jinit_BasicProfileActionScriptOutput_2(label, node):
    super.jinit_BasicProfileActionScriptProcessor_2(label, node)
    self.jfields_BasicProfileActionScriptOutput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicProfileActionScriptOutput_1(label):
    super.jinit_BasicProfileActionScriptProcessor_1(label)
    self.jfields_BasicProfileActionScriptOutput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionScriptOutputData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

