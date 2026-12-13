# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name KeyNameDefaultComboBoxModelFactory
extends JObject

const jinterfaces_KeyNameDefaultComboBoxModelFactory = " "
const jclassname_KeyNameDefaultComboBoxModelFactory = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory"

func jfields_KeyNameDefaultComboBoxModelFactory():
    return self

func jinit_KeyNameDefaultComboBoxModelFactory_0():
    super.jinit_JObject_0()
    self.jfields_KeyNameDefaultComboBoxModelFactory()
    pass
    return self

static func getInstance_0():
    var defaultComboBoxModel = DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = KeySingletonFactory.getArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(keyArray)):
            var keyAsString = KeyEvent.getKeyText_1(keyArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            defaultComboBoxModel.addElement_1(keyAsString)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return defaultComboBoxModel

