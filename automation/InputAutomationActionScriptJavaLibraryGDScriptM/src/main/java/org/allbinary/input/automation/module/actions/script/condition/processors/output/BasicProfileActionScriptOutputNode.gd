# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name BasicProfileActionScriptOutputNode
extends JObject

const jinterfaces_BasicProfileActionScriptOutputNode = " "
const jclassname_BasicProfileActionScriptOutputNode = "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutputNode"

func jfields_BasicProfileActionScriptOutputNode():
    return self

func jinit_BasicProfileActionScriptOutputNode_1(node):
    super.jinit_JObject_0()
    self.jfields_BasicProfileActionScriptOutputNode()
    var actionNode = DomSearchHelper.getNode_2(GenericProfileActionScriptOutputData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicProfileActionScriptOutputNode_0():
    super.jinit_JObject_0()
    self.jfields_BasicProfileActionScriptOutputNode()
    pass
    return self

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionScriptOutputData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

