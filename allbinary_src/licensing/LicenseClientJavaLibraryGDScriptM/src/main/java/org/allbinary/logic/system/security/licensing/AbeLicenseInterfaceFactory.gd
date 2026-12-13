# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name AbeLicenseInterfaceFactory
extends JObject

const jinterfaces_AbeLicenseInterfaceFactory = " "
const jclassname_AbeLicenseInterfaceFactory = "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory"
var logUtil = null
var commonStrings = null
var time = 0
var check = false
var checkPeriod = 36000000
var abeLicenseInterface = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_AbeLicenseInterfaceFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_AbeLicenseInterfaceFactory()
    SINGLETON = value
    return value

static var jclinitstate_AbeLicenseInterfaceFactory = false
static func jclinit_AbeLicenseInterfaceFactory():
    if jclinitstate_AbeLicenseInterfaceFactory:
        return
    jclinitstate_AbeLicenseInterfaceFactory = true
    SINGLETON = AbeLicenseInterfaceFactory.new().jinit_AbeLicenseInterfaceFactory_0()

func jfields_AbeLicenseInterfaceFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AbeLicenseInterfaceFactory()
    return AbeLicenseInterfaceFactory.SINGLETON

func jinit_AbeLicenseInterfaceFactory_0():
    jclinit_AbeLicenseInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_AbeLicenseInterfaceFactory()
    pass
    return self

func getLicenseInstance_1(abeClientInformation):
    if isTimeToGetKey_0():
        return get_1(abeClientInformation)
    else:
        return self.abeLicenseInterface
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func get_1(abeClientInformation):
    while true:
        self.logUtil.putF_3("Getting Keys", self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.abeLicenseInterface = AbeNoLicense.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var licenseClient = AbeLicenseClient.new().jinit_AbeLicenseClient_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.abeLicenseInterface = licenseClient.get_1(abeClientInformation)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.abeLicenseInterface != null):
            self.logUtil.putF_3((J.jstrs("Default Key: ") + J.jstr(self.abeLicenseInterface.getKey_1(AbeClientInformationData.getInstance_0().KEY))), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return self.abeLicenseInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var e = JThrowable.take()
        self.logUtil.put_4("Licensing IO Error", self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(LicensingException.new().jinit_LicensingException_1("License Server Connection Error"))
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Licensing Failure", self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(LicensingException.new().jinit_LicensingException_1((J.jstrs("Unknown License Failure: ") + J.jstrs(getClass_0().getName_0()))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isTimeToGetKey_0():
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var currentTime = calendar.getTimeInMillis_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (((((self.abeLicenseInterface == null) or J.jsame(self.abeLicenseInterface, AbeNoLicense.getInstance_0())) or (not self.abeLicenseInterface.hasKey_0())) or isCheck_0()) or ((currentTime - self.checkPeriod) > self.time)):
        self.abeLicenseInterface = null
        self.time = currentTime
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func setCheck_1(check):
    self.check = check

func isCheck_0():
    return self.check

