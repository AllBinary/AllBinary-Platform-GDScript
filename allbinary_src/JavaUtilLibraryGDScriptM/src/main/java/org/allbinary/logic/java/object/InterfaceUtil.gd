# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
class_name InterfaceUtil
extends JObject

const jinterfaces_InterfaceUtil = " "
const jclassname_InterfaceUtil = "org.allbinary.logic.java.anyType.InterfaceUtil"

func jfields_InterfaceUtil():
    return self

func jinit_InterfaceUtil_0():
    super.jinit_JObject_0()
    self.jfields_InterfaceUtil()
    pass
    return self

static func viewAll_2(myClass, lineBreak):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var interfaces = myClass.getInterfaces_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(lineBreak)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Interfaces: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(lineBreak)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(interfaces)):
            stringBuffer.append_1("Interface: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(interfaces[index].getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(lineBreak)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

static func getClass_2(interfaceName, interfaces):
    if (((interfaceName != null) and (interfaces != null)) and (J.jlen(interfaces) > 0)):
        if true:
            var index = 0
            while (index < J.jlen(interfaces)):
                if (J.s_indexOf_1(interfaces[index].getName_0(), interfaceName) >= 0):
                    return interfaces[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

static func isImplemented_2_Class_Object(clazz, anyType):
    var classes = J.d_getClass_0(anyType).getInterfaces_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < J.jlen(classes)):
            if (J.s_compareTo_1(clazz.getName_0(), classes[index].getName_0()) == 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

static func isImplemented_2_String_Object(className, anyType):
    var classes = J.d_getClass_0(anyType).getInterfaces_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < J.jlen(classes)):
            if (J.s_indexOf_1(classes[index].getName_0(), className) == 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

static func isImplementedView_2(clazz, anyType):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var classes = J.d_getClass_0(anyType).getInterfaces_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("isImplementedView: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(classes)):
            stringBuffer.append_1(clazz.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" should be = ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(classes[index].getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(classes[index].getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

