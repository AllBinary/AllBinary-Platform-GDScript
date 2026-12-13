# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android
class_name AndroidOS
extends GenericOperatingSystem

const jinterfaces_AndroidOS = " "
const jclassname_AndroidOS = "org.allbinary.logic.system.os.android.AndroidOS"
var stringBuffer = null
var DEVICE_ID = "DeviceId"
var DEVICE_SOFTWARE_VERSION = "DeviceSoftwareVersion"
var LINE_1_NUMBER = "Line1Number"
var OUYA = "ouya"

func jfields_AndroidOS():
    self.stringBuffer = StringMaker.new().jinit_StringMaker_0()
    return self

func jinit_AndroidOS_0():
    super.jinit_GenericOperatingSystem_0()
    self.jfields_AndroidOS()
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (SDK_VERSION > 10):
        self.scalable = true
    var properties = AndroidSystemProperties.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var commonStrings = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(self.DEVICE_ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getDeviceId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(self.DEVICE_SOFTWARE_VERSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getDeviceSoftwareVersion_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(self.LINE_1_NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getLine1Number_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("NetworkCountryIso")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getNetworkCountryIso_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("NetworkOperator")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getNetworkOperator_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("NetworkOperatorName")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getNetworkOperatorName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("NetworkType")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.appendint_1(properties.getNetworkType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("PhoneType")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.appendint_1(properties.getPhoneType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("SimCountryIso")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getSimCountryIso_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("SimOperator")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getSimOperator_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("SimOperatorName")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getSimOperatorName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("SimSerialNumber")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getSimSerialNumber_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("SubscriberId")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getSubscriberId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("VoiceMailAlphaTag")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getVoiceMailAlphaTag_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1("VoiceMailNumber")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(properties.getVoiceMailNumber_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stringBuffer.append_1(commonStrings.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isOverScan_0():
    var properties = AndroidSystemProperties.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (J.s_indexOf_1(J.d_toLowerCase_0(properties.getDevice_0()), self.OUYA) >= 0):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getOverScanXPercent_0():
    return 90

func getOverScanYPercent_0():
    return 90

func toString_0():
    var osBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    osBuffer.append_1(super.toString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    osBuffer.append_1(CommonSeps.getInstance_0().SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    osBuffer.append_1("Other System Info: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    osBuffer.append_1(J.d_toString_0(self.stringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(osBuffer)

