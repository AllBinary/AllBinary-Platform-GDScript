# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
class_name CapitalEvent
extends AllBinaryEventObject

const jinterfaces_CapitalEvent = " "
const jclassname_CapitalEvent = "org.allbinary.game.layer.capital.event.CapitalEvent"
var value_pCapitalEvent = 0

func jfields_CapitalEvent():
    return self

func jinit_CapitalEvent_1(anyType):
    super.jinit_AllBinaryEventObject_1(anyType)
    self.jfields_CapitalEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("CapitalEvent: Value: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getValue_0():
    return self.value_pCapitalEvent

func setValue_1(value):
    self.value_pCapitalEvent = value

