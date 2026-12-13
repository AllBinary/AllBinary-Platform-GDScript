# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android
class_name AndroidOperatingSystemFactory
extends JObject

const jinterfaces_AndroidOperatingSystemFactory = " "
const jclassname_AndroidOperatingSystemFactory = "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory"
var logUtil = null
var tsUtil = null
static var instance = null
static func jget_instance():
    jclinit_AndroidOperatingSystemFactory()
    return instance
static func jset_instance(value):
    jclinit_AndroidOperatingSystemFactory()
    instance = value
    return value

static var jclinitstate_AndroidOperatingSystemFactory = false
static func jclinit_AndroidOperatingSystemFactory():
    if jclinitstate_AndroidOperatingSystemFactory:
        return
    jclinitstate_AndroidOperatingSystemFactory = true
    instance = AndroidOperatingSystemFactory.new().jinit_AndroidOperatingSystemFactory_0()

func jfields_AndroidOperatingSystemFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.tsUtil = TsUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AndroidOperatingSystemFactory()
    return AndroidOperatingSystemFactory.instance

func jinit_AndroidOperatingSystemFactory_0():
    jclinit_AndroidOperatingSystemFactory()
    super.jinit_JObject_0()
    self.jfields_AndroidOperatingSystemFactory()
    pass
    return self

func getOperatingSystemInstance_0():
    while true:
        var GenericOperatingSystem = null
        var systemProperties = SystemProperties.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var osName = systemProperties.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.tsUtil.compareTo_2(osName, OperatingSystems.getInstance_0().ANDROID) == 0):
            GenericOperatingSystem = AndroidOS.new().jinit_AndroidOS_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if OperatingSystems.getInstance_0().isUnknownSpecificOSAllowed_0():
                GenericOperatingSystem = AndroidOS.new().jinit_AndroidOS_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Specific Android OS Not Supported: ") + J.jstrs(osName))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return GenericOperatingSystem
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.put_4("Failed to get OperatingSystem returning NoOperatingSystem", self, commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return NoOperatingSystem.jget_NO_OPERATING_SYSTEM()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

