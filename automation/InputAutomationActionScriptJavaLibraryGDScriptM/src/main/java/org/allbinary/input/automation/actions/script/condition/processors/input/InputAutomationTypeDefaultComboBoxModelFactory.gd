# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name InputAutomationTypeDefaultComboBoxModelFactory
extends JObject

const jinterfaces_InputAutomationTypeDefaultComboBoxModelFactory = " "
const jclassname_InputAutomationTypeDefaultComboBoxModelFactory = "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory"

func jfields_InputAutomationTypeDefaultComboBoxModelFactory():
    return self

func jinit_InputAutomationTypeDefaultComboBoxModelFactory_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationTypeDefaultComboBoxModelFactory()
    pass
    return self

static func getInstance_0():
    var defaultComboBoxModel = DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var set = InputRobotFactory.getInstance_0().get_0().keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(nameArray)
    if true:
        var index = 0
        while (index < size):
            defaultComboBoxModel.addElement_1(nameArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return defaultComboBoxModel

