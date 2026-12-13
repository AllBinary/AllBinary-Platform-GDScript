# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name KeyCharDefaultComboBoxModelFactory
extends JObject

const jinterfaces_KeyCharDefaultComboBoxModelFactory = " "
const jclassname_KeyCharDefaultComboBoxModelFactory = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory"

func jfields_KeyCharDefaultComboBoxModelFactory():
    return self

func jinit_KeyCharDefaultComboBoxModelFactory_0():
    super.jinit_JObject_0()
    self.jfields_KeyCharDefaultComboBoxModelFactory()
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
            var nextKey = keyArray[index]
            var keyStroke = KeyStroke.getKeyStroke_2(J.d_intValue_0(nextKey), 0)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var keyChar = KeyStrokeMap.getChar_1(keyStroke)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            defaultComboBoxModel.addElement_1(Character.toString_1(keyChar))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return defaultComboBoxModel

