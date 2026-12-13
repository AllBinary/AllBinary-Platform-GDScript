# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors
class_name BasicProfileActionScriptProcessor
extends ProfileActionScriptItem

const jinterfaces_BasicProfileActionScriptProcessor = " ProfileActionScriptProcessorInterface "
const jclassname_BasicProfileActionScriptProcessor = "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor"

func jfields_BasicProfileActionScriptProcessor():
    return self

func jinit_BasicProfileActionScriptProcessor_2(label, node):
    super.jinit_ProfileActionScriptItem_2(label, node)
    self.jfields_BasicProfileActionScriptProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicProfileActionScriptProcessor_1(label):
    super.jinit_ProfileActionScriptItem_1(label)
    self.jfields_BasicProfileActionScriptProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func actionPerformed_1(actionEvent):
    super.actionPerformed_1(actionEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptProcessor, "DELETE")) == 0):
        if J.jinstanceof(getParent_0(), "ProfileActionScriptConditionInterface"):
            var profileActionScriptConditionInterface = getParent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            profileActionScriptConditionInterface.removeProcessor_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return
            JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionScriptProcessorData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

