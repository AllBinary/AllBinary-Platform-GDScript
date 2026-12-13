# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name AbeNoLicense
extends JObject

const jinterfaces_AbeNoLicense = " AbeLicenseInterface "
const jclassname_AbeNoLicense = "org.allbinary.logic.system.security.licensing.AbeNoLicense"
var serverVector = null
static var abeNoLicense = null
static func jget_abeNoLicense():
    jclinit_AbeNoLicense()
    return abeNoLicense
static func jset_abeNoLicense(value):
    jclinit_AbeNoLicense()
    abeNoLicense = value
    return value

static var jclinitstate_AbeNoLicense = false
static func jclinit_AbeNoLicense():
    if jclinitstate_AbeNoLicense:
        return
    jclinitstate_AbeNoLicense = true
    abeNoLicense = AbeNoLicense.new().jinit_AbeNoLicense_0()

func jfields_AbeNoLicense():
    self.serverVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_AbeNoLicense_0():
    jclinit_AbeNoLicense()
    super.jinit_JObject_0()
    self.jfields_AbeNoLicense()
    pass
    return self

static func getInstance_0():
    jclinit_AbeNoLicense()
    return AbeNoLicense.abeNoLicense

func hasKey_0():
    return false

func getKey_1(keyName):
    return StringUtil.getInstance_0().EMPTY_STRING

func getLicenseId_0():
    return StringUtil.getInstance_0().EMPTY_STRING

func getSpecial_0():
    return StringUtil.getInstance_0().EMPTY_STRING

func getServers_0():
    return self.serverVector

func isValid_0():
    return false

func getLicenseType_0():
    return LicenseTypeFactory.getInstance_0().UNKNOWN

