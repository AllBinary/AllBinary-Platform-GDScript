# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name AndroidGameKey
extends JInput

const jinterfaces_AndroidGameKey = " "
const jclassname_AndroidGameKey = "org.allbinary.game.input.AndroidGameKey"

func jfields_AndroidGameKey():
    return self

func jinit_AndroidGameKey_2(keyCode, name):
    super.jinit_JInput_2(keyCode, name)
    self.jfields_AndroidGameKey()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inputFactory = InputFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    inputFactory.inputIntegerArray[getId_0()] = self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toString_0():
    return (J.jstrs("AndroidGameKey: ") + J.jstrs(super.toString_0()))

static func getString_1(keyCode):
    var input = InputFactory.getInstance_0().getInstanceById_1(keyCode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (input != null):
        return input.getName_0()
    else:
        return StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

