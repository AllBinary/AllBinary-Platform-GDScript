# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType.clazz
class_name ClassUtil
extends JObject

const jinterfaces_ClassUtil = " "
const jclassname_ClassUtil = "org.allbinary.logic.java.anyType.clazz.ClassUtil"

func jfields_ClassUtil():
    return self

func jinit_ClassUtil_0():
    super.jinit_JObject_0()
    self.jfields_ClassUtil()
    pass
    return self

static func viewAll_2_Object_String(anyType, lineBreak):
    if (anyType != null):
        return ClassUtil.viewAll_2_Object_String(J.d_getClass_0(anyType), lineBreak)
    else:
        return "Object Null"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func viewAll_2_Class_String(myClass, lineBreak):
    if (myClass != null):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var classes = myClass.getClasses_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Class: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(myClass.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" uses ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(J.jlen(classes))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" other classes")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Classes: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < J.jlen(classes)):
                stringBuffer.append_1("Class: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(classes[index].getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(lineBreak)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(InterfaceUtil.viewAll_2(myClass, lineBreak))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(ConstructorUtil.viewAll_2(myClass, lineBreak))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(lineBreak)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(MethodUtil.viewAll_2(myClass, lineBreak))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(stringBuffer)
    else:
        return "Class Null"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

