# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
class_name ConstructorUtil
extends JObject

const jinterfaces_ConstructorUtil = " "
const jclassname_ConstructorUtil = "org.allbinary.logic.java.anyType.ConstructorUtil"

func jfields_ConstructorUtil():
    return self

func jinit_ConstructorUtil_0():
    super.jinit_JObject_0()
    self.jfields_ConstructorUtil()
    pass
    return self

static func viewAll_2(myClass, lineBreak):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var constructor = myClass.getConstructors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Constructors: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(lineBreak)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(constructor)):
            stringBuffer.append_1(ConstructorUtil.view_2(constructor[index], lineBreak))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

static func view_2(constructor, lineBreak):
    if (constructor != null):
        var commonSeps = CommonSeps.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(constructor.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var classes = constructor.getParameterTypes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < J.jlen(classes)):
                stringBuffer.append_1(commonSeps.SPACE)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(classes[index].getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(commonSeps.COLON)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendint_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(stringBuffer)
    else:
        return "Constructor Null"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

