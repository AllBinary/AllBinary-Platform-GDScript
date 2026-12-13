# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
class_name HardwareFactory
extends JObject

const jinterfaces_HardwareFactory = " "
const jclassname_HardwareFactory = "org.allbinary.logic.system.hardware.HardwareFactory"
var logUtil = null
var tsUtil = null
static var instance = null
static func jget_instance():
    jclinit_HardwareFactory()
    return instance
static func jset_instance(value):
    jclinit_HardwareFactory()
    instance = value
    return value

static var jclinitstate_HardwareFactory = false
static func jclinit_HardwareFactory():
    if jclinitstate_HardwareFactory:
        return
    jclinitstate_HardwareFactory = true
    instance = HardwareFactory.new().jinit_HardwareFactory_0()

func jfields_HardwareFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.tsUtil = TsUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_HardwareFactory()
    return HardwareFactory.instance

func jinit_HardwareFactory_0():
    jclinit_HardwareFactory()
    super.jinit_JObject_0()
    self.jfields_HardwareFactory()
    pass
    return self

func getInstance_1(os):
    while true:
        var operatingSystems = OperatingSystems.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.tsUtil.compareTo_2(os.getName_0(), operatingSystems.ANDROID) == 0):
            var jreturnN67729 = AndroidHardware.new().jinit_AndroidHardware_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN67729
        elif (self.tsUtil.compareTo_2(os.getName_0(), operatingSystems.HARMONY) == 0):
            var jreturnN67705 = AndroidHardware.new().jinit_AndroidHardware_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN67705
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Hardware Imp for: ") + J.jstrs(os.getName_0()))))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.put_4("Ignoring Exception Returning NoHardware", self, commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return NoHardware.new().jinit_NoHardware_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

