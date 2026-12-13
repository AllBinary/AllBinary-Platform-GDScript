# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
class_name OperatingSystemFactory
extends JObject

const jinterfaces_OperatingSystemFactory = " "
const jclassname_OperatingSystemFactory = "org.allbinary.logic.system.os.OperatingSystemFactory"
var logUtil = null
var genericOperatingSystem = null
var hasDetected = false
static var instance = null
static func jget_instance():
    jclinit_OperatingSystemFactory()
    return instance
static func jset_instance(value):
    jclinit_OperatingSystemFactory()
    instance = value
    return value

static var jclinitstate_OperatingSystemFactory = false
static func jclinit_OperatingSystemFactory():
    if jclinitstate_OperatingSystemFactory:
        return
    jclinitstate_OperatingSystemFactory = true
    instance = OperatingSystemFactory.new().jinit_OperatingSystemFactory_0()

func jfields_OperatingSystemFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.genericOperatingSystem = NoOperatingSystem.jget_NO_OPERATING_SYSTEM()
    return self

static func getInstance_0():
    jclinit_OperatingSystemFactory()
    return OperatingSystemFactory.instance

func jinit_OperatingSystemFactory_0():
    jclinit_OperatingSystemFactory()
    super.jinit_JObject_0()
    self.jfields_OperatingSystemFactory()
    pass
    return self

func getOperatingSystemInstance_0():
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var systemProperties = SystemProperties.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var osName = systemProperties.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not self.hasDetected):
            self.hasDetected = true
            if (J.s_indexOf_1(osName, OperatingSystems.getInstance_0().ANDROID) >= 0):
                self.logUtil.putF_3("Found a Android OS", self, commonStrings.GET_INSTANCE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Operating System Info: ").append_1(J.d_toString_0(self.genericOperatingSystem))), self, commonStrings.GET_INSTANCE)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_indexOf_1(osName, OperatingSystems.getInstance_0().HARMONY) >= 0):
                self.logUtil.putF_3("Found a Harmony OS", self, commonStrings.GET_INSTANCE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Operating System Info: ").append_1(J.d_toString_0(self.genericOperatingSystem))), self, commonStrings.GET_INSTANCE)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("OS Not Supported: ").append_1(osName))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.genericOperatingSystem = NoOperatingSystem.jget_NO_OPERATING_SYSTEM()
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.genericOperatingSystem

