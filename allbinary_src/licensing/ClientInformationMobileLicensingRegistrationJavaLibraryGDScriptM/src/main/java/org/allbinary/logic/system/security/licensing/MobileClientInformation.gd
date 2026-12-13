# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name MobileClientInformation
extends AbeClientInformation

const jinterfaces_MobileClientInformation = " "
const jclassname_MobileClientInformation = "org.allbinary.logic.system.security.licensing.MobileClientInformation"
static var DESC = "Mobile"
static func jget_DESC():
    jclinit_MobileClientInformation()
    return DESC
static func jset_DESC(value):
    jclinit_MobileClientInformation()
    DESC = value
    return value
static var ANDROID_DESC = null
static func jget_ANDROID_DESC():
    jclinit_MobileClientInformation()
    return ANDROID_DESC
static func jset_ANDROID_DESC(value):
    jclinit_MobileClientInformation()
    ANDROID_DESC = value
    return value

static var jclinitstate_MobileClientInformation = false
static func jclinit_MobileClientInformation():
    if jclinitstate_MobileClientInformation:
        return
    jclinitstate_MobileClientInformation = true
    ANDROID_DESC = (J.jstrs("Android") + J.jstr(MobileClientInformation.DESC))

func jfields_MobileClientInformation():
    return self

func jinit_MobileClientInformation_4(name, version, specialName, shortName):
    jclinit_MobileClientInformation()
    super.jinit_AbeClientInformation_4(name, version, J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(specialName).append_1(CommonSeps.getInstance_0().SPACE).append_1(PartnerIdentifierFileUtil.getInstance_0().get_0())), shortName)
    self.jfields_MobileClientInformation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var string = getSpecialName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var number = J.s_substring_1(string, (((int(J.s_length_0(string) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (Integer.getInteger_1(number) == null):
        setHardSale_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if isHardSale_0():
        self.logUtil.putF_3("Use Hard Coded Selling", self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.logUtil.putF_3("Don't Use Hard Coded Selling", self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toHashtable_0():
    var hashtable = super.toHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var registrationConfiguration = RegistrationConfiguration.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashtable.put_2(registrationConfiguration.NAME, registrationConfiguration.getRegistrationCode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashtable

