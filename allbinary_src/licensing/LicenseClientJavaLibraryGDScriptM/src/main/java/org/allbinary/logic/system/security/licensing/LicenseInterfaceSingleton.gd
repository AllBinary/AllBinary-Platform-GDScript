# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name LicenseInterfaceSingleton
extends JObject

const jinterfaces_LicenseInterfaceSingleton = " "
const jclassname_LicenseInterfaceSingleton = "org.allbinary.logic.system.security.licensing.LicenseInterfaceSingleton"
static var licenseInterface = null
static func jget_licenseInterface():
    jclinit_LicenseInterfaceSingleton()
    return licenseInterface
static func jset_licenseInterface(value):
    jclinit_LicenseInterfaceSingleton()
    licenseInterface = value
    return value

static var jclinitstate_LicenseInterfaceSingleton = false
static func jclinit_LicenseInterfaceSingleton():
    if jclinitstate_LicenseInterfaceSingleton:
        return
    jclinitstate_LicenseInterfaceSingleton = true
    licenseInterface = AbeNoLicense.getInstance_0()

func jfields_LicenseInterfaceSingleton():
    return self

func jinit_LicenseInterfaceSingleton_0():
    jclinit_LicenseInterfaceSingleton()
    super.jinit_JObject_0()
    self.jfields_LicenseInterfaceSingleton()
    return self

static func getInstance_0():
    jclinit_LicenseInterfaceSingleton()
    return LicenseInterfaceSingleton.licenseInterface

static func init_1(licenseInterface):
    jclinit_LicenseInterfaceSingleton()
    if (licenseInterface != null):
        LicenseInterfaceSingleton.licenseInterface = licenseInterface

