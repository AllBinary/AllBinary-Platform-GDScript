# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name BasicProfileActionScriptInputNode
extends JObject

const jinterfaces_BasicProfileActionScriptInputNode = " "
const jclassname_BasicProfileActionScriptInputNode = "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInputNode"

func jfields_BasicProfileActionScriptInputNode():
    return self

func jinit_BasicProfileActionScriptInputNode_1(node):
    super.jinit_JObject_0()
    self.jfields_BasicProfileActionScriptInputNode()
    var actionNode = DomSearchHelper.getNode_2(GenericProfileActionScriptInputData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicProfileActionScriptInputNode_0():
    super.jinit_JObject_0()
    self.jfields_BasicProfileActionScriptInputNode()
    pass
    return self

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionScriptInputData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

