# Generated Code Do Not Modify
# package org.allbinary.logic.java.array
class_name IntArrayUtil
extends JObject

const jinterfaces_IntArrayUtil = " "
const jclassname_IntArrayUtil = "org.allbinary.logic.java.array.IntArrayUtil"

func jfields_IntArrayUtil():
    return self

func jinit_IntArrayUtil_0():
    super.jinit_JObject_0()
    self.jfields_IntArrayUtil()
    pass
    return self

static func toString_1_intArr(array):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(array)):
            stringBuffer.appendint_1(array[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < J.jlen(array)):
                stringBuffer.append_1(", ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

static func toString_1_intArrArr(array):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(array)):
            stringBuffer.append_1("{")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if true:
                var index2 = 0
                while (index2 < J.jlen(array[index])):
                    stringBuffer.appendint_1(array[index][index2])
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (index2 < (((int(J.jlen(array[index]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        stringBuffer.append_1(", ")
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("}")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < (((int(J.jlen(array) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                stringBuffer.append_1(", \n")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

static func toString_1_intArrArrArr(array):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(array)):
            stringBuffer.append_1("{")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if true:
                var index2 = 0
                while (index2 < J.jlen(array[index])):
                    stringBuffer.append_1("{")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if true:
                        var index3 = 0
                        while (index3 < J.jlen(array[index][index2])):
                            stringBuffer.appendint_1(array[index][index2][index3])
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            if (index3 < (((int(J.jlen(array[index][index2]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                                stringBuffer.append_1(", ")
                                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            index3 = J.jint(index3 + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    stringBuffer.append_1("}")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (index2 < (((int(J.jlen(array[index]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        stringBuffer.append_1(", ")
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("}")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < (((int(J.jlen(array) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                stringBuffer.append_1(", \n")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

