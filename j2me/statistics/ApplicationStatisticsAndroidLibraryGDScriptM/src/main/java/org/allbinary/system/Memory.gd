# Generated Code Do Not Modify
# package org.allbinary.system
class_name Memory
extends JObject

const jinterfaces_Memory = " "
const jclassname_Memory = "org.allbinary.system.Memory"

func jfields_Memory():
    return self

func jinit_Memory_0():
    super.jinit_JObject_0()
    self.jfields_Memory()
    return self

static func getInfo_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var maxUtilizedMemoryAvailable = Runtime.getRuntime_0().maxMemory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var memoryUsed = Runtime.getRuntime_0().totalMemory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("APK Memory: Available: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(maxUtilizedMemoryAvailable)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("/")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(Runtime.getRuntime_0().maxMemory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Used: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(memoryUsed)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Free: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1((maxUtilizedMemoryAvailable - memoryUsed))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("/")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1((Runtime.getRuntime_0().maxMemory_0() - memoryUsed))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

