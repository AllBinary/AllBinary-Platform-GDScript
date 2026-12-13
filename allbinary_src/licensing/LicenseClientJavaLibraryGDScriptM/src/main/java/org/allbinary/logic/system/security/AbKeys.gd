# Generated Code Do Not Modify
# package org.allbinary.logic.system.security
class_name AbKeys
extends JObject

const jinterfaces_AbKeys = " "
const jclassname_AbKeys = "org.allbinary.logic.system.security.AbKeys"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_AbKeys()
    return instance
static func jset_instance(value):
    jclinit_AbKeys()
    instance = value
    return value

static var jclinitstate_AbKeys = false
static func jclinit_AbKeys():
    if jclinitstate_AbKeys:
        return
    jclinitstate_AbKeys = true
    instance = AbKeys.new().jinit_AbKeys_0()

func jfields_AbKeys():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AbKeys()
    return AbKeys.instance

func jinit_AbKeys_0():
    jclinit_AbKeys()
    super.jinit_JObject_0()
    self.jfields_AbKeys()
    pass
    return self

func getKey_2(abeClientInformation, keyName):
    while true:
        self.logUtil.putF_3((J.jstrs("Getting Key: ") + J.jstrs(keyName)), self, "getKey")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((((J.s_compareTo_1(keyName, "DirectX 8") == 0) or (J.s_compareTo_1(keyName, "DirectX") == 0)) or (J.s_compareTo_1(keyName, "Low Level") == 0)) or (J.s_compareTo_1(keyName, "System Drivers") == 0)):
            return "Temp For Input Library"
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67664 = AbeLicenseInterfaceFactory.getInstance_0().getLicenseInstance_1(abeClientInformation).getKey_1(keyName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67664
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Licensing Failure", self, "getKey()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(LicensingException.new().jinit_LicensingException_1("Unknown License Failure"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

