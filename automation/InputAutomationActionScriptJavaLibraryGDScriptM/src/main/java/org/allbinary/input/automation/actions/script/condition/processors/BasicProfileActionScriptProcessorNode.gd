# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors
class_name BasicProfileActionScriptProcessorNode
extends JObject

const jinterfaces_BasicProfileActionScriptProcessorNode = " "
const jclassname_BasicProfileActionScriptProcessorNode = "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessorNode"

func jfields_BasicProfileActionScriptProcessorNode():
    return self

func jinit_BasicProfileActionScriptProcessorNode_1(node):
    super.jinit_JObject_0()
    self.jfields_BasicProfileActionScriptProcessorNode()
    var actionNode = DomSearchHelper.getNode_2(GenericProfileActionScriptProcessorData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicProfileActionScriptProcessorNode_0():
    super.jinit_JObject_0()
    self.jfields_BasicProfileActionScriptProcessorNode()
    pass
    return self

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionScriptProcessorData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

