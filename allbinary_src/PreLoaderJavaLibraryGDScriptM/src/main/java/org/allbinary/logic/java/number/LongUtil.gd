# Generated Code Do Not Modify
# package org.allbinary.logic.java.number
class_name LongUtil
extends JObject

const jinterfaces_LongUtil = " "
const jclassname_LongUtil = "org.allbinary.logic.java.number.LongUtil"

func jfields_LongUtil():
    return self

func jinit_LongUtil_0():
    super.jinit_JObject_0()
    self.jfields_LongUtil()
    pass
    return self

static func fillIn_1(end):
    var frameStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (frameStringBuffer.length_0() < LongData.MAX_LONG_LENGTH):
        var commonPhoneStrings = CommonPhoneStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var size = (LongData.MAX_LONG_LENGTH - frameStringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size):
                frameStringBuffer.append_1(commonPhoneStrings.ZERO)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameStringBuffer.append_1(end)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(frameStringBuffer)

