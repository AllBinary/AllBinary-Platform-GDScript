# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name InitDb
extends JObject

const jinterfaces_InitDb = " "
const jclassname_InitDb = "org.allbinary.business.installer.InitDb"
var anyType = null
var METHOD_CALL_GET_HOST_NAME = "getHostName"
var METHOD_CALL_ADD_USERS = "addUsers"
var METHOD_CALL_ADD_DATABASES = "addDatabases"
var METHOD_CALL_ADD_TABLES = "addTables"
var METHOD_CALL_TEMP_MAIN_PATH = "useTemporaryMainPath"
var METHOD_CALL_MAIN_PATH = "useNormalMainPath"

func jfields_InitDb():
    return self

func jinit_InitDb_0():
    super.jinit_JObject_0()
    self.jfields_InitDb()
    pass
    return self

func jinit_InitDb_1(dbConnectionInfo):
    super.jinit_JObject_0()
    self.jfields_InitDb()
    pass
    return self

func setHelper_1(anyType):
    self.anyType = anyType

func getHelper_0():
    return self.anyType

func getHostName_0():
    while true:
        var dynamicClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = dynamicClass.getMethod_2(self.METHOD_CALL_GET_HOST_NAME, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addUsers_0():
    while true:
        var dynamicClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = dynamicClass.getMethod_2(self.METHOD_CALL_ADD_USERS, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN66646 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN66646
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addDatabases_0():
    while true:
        var dynamicClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = dynamicClass.getMethod_2(self.METHOD_CALL_ADD_DATABASES, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN66920 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN66920
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addTables_0():
    while true:
        var dynamicClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = dynamicClass.getMethod_2(self.METHOD_CALL_ADD_TABLES, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67194 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67194
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func useTemporaryMainPath_0():
    while true:
        var dynamicClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = dynamicClass.getMethod_2(self.METHOD_CALL_TEMP_MAIN_PATH, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67468 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67468
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func useNormalMainPath_0():
    while true:
        var dynamicClass = J.d_getClass_0(self.anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = dynamicClass.getMethod_2(self.METHOD_CALL_MAIN_PATH, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67742 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67742
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

