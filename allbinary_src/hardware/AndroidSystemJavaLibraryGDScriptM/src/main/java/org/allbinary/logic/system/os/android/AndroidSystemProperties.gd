# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android
class_name AndroidSystemProperties
extends JObject

const jinterfaces_AndroidSystemProperties = " "
const jclassname_AndroidSystemProperties = "org.allbinary.logic.system.os.android.AndroidSystemProperties"
var commonStrings = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_AndroidSystemProperties()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_AndroidSystemProperties()
    SINGLETON = value
    return value

static var jclinitstate_AndroidSystemProperties = false
static func jclinit_AndroidSystemProperties():
    if jclinitstate_AndroidSystemProperties:
        return
    jclinitstate_AndroidSystemProperties = true
    SINGLETON = AndroidSystemProperties.new().jinit_AndroidSystemProperties_1(ResourceUtil.getInstance_0().getContext_0())

func jfields_AndroidSystemProperties():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AndroidSystemProperties()
    return AndroidSystemProperties.SINGLETON

func jinit_AndroidSystemProperties_1(context):
    jclinit_AndroidSystemProperties()
    super.jinit_JObject_0()
    self.jfields_AndroidSystemProperties()
    pass
    return self

func getDeviceId_0():
    return StringUtil.getInstance_0().EMPTY_STRING

func getDeviceSoftwareVersion_0():
    return self.commonStrings.DISABLE

func getLine1Number_0():
    return self.commonStrings.DISABLE

func getNetworkCountryIso_0():
    return self.commonStrings.DISABLE

func getNetworkOperator_0():
    return self.commonStrings.DISABLE

func getNetworkOperatorName_0():
    return self.commonStrings.DISABLE

func getSimCountryIso_0():
    return self.commonStrings.DISABLE

func getSimOperator_0():
    return self.commonStrings.DISABLE

func getSimOperatorName_0():
    return self.commonStrings.DISABLE

func getSimSerialNumber_0():
    return self.commonStrings.DISABLE

func getSubscriberId_0():
    return self.commonStrings.DISABLE

func getVoiceMailAlphaTag_0():
    return self.commonStrings.DISABLE

func getVoiceMailNumber_0():
    return self.commonStrings.DISABLE

func getNetworkType_0():
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getPhoneType_0():
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getBoard_0():
    return Build.BOARD

func getBrand_0():
    return Build.BRAND

func getDevice_0():
    return Build.DEVICE

func getFingerprint_0():
    return Build.FINGERPRINT

func getHost_0():
    return Build.HOST

func getId_0():
    return Build.ID

func getModel_0():
    return Build.MODEL

func getProduct_0():
    return Build.PRODUCT

func getTags_0():
    return Build.TAGS

func getTime_0():
    return Build.TIME

func getType_0():
    return Build.TYPE

func getUser_0():
    return Build.USER

