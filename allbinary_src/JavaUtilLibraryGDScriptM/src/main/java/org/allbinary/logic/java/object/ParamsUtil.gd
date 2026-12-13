# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
class_name ParamsUtil
extends JObject

const jinterfaces_ParamsUtil = " "
const jclassname_ParamsUtil = "org.allbinary.logic.java.anyType.ParamsUtil"

func jfields_ParamsUtil():
    return self

func jinit_ParamsUtil_0():
    super.jinit_JObject_0()
    self.jfields_ParamsUtil()
    pass
    return self

static func viewParams_1(params):
    if (params != null):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < J.jlen(params)):
                stringBuffer.append_1(" ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(params[index].getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(stringBuffer)
    else:
        return "Params Null"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

