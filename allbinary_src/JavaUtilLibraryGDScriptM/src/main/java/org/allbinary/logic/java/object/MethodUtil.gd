# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
class_name MethodUtil
extends JObject

const jinterfaces_MethodUtil = " "
const jclassname_MethodUtil = "org.allbinary.logic.java.anyType.MethodUtil"

func jfields_MethodUtil():
    return self

func jinit_MethodUtil_0():
    super.jinit_JObject_0()
    self.jfields_MethodUtil()
    pass
    return self

static func viewAll_2(myClass, lineBreak):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var method = myClass.getMethods_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Methods: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(lineBreak)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(method)):
            stringBuffer.append_1(method[index].getReturnType_0().getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(method[index].getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("(")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            ParamsUtil.viewParams_1(method[index].getParameterTypes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(")")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(lineBreak)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

