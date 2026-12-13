# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration
class_name LicenseRegistrationUtil
extends JObject

const jinterfaces_LicenseRegistrationUtil = " "
const jclassname_LicenseRegistrationUtil = "org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil"

func jfields_LicenseRegistrationUtil():
    return self

func jinit_LicenseRegistrationUtil_0():
    super.jinit_JObject_0()
    self.jfields_LicenseRegistrationUtil()
    pass
    return self

static func process_2(abeClientInformation, registrationId):
    while true:
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3((J.jstrs(CommonLabels.getInstance_0().START_LABEL) + J.jstrs("License Registration")), "LicenseRegistrationUtil", commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var registrationConfiguration = RegistrationConfiguration.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        registrationConfiguration.setRegistrationCode_1(registrationId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        registrationConfiguration.write_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashtable = abeClientInformation.toHashtable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(RegistrationConfiguration.getInstance_0().NAME, registrationId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2("message", SpecialMessageUtil.getInstance_0().get_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        XmlRpcRemoteLicenseRegistrationClient.new().jinit_XmlRpcRemoteLicenseRegistrationClient_1(abeClientInformation).get_1(hashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putOE_4("License Registration Exception", "LicenseRegistrationUtil", "License Registration", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

