# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name LicenseTypeFactory
extends JObject

const jinterfaces_LicenseTypeFactory = " "
const jclassname_LicenseTypeFactory = "org.allbinary.logic.system.security.licensing.LicenseTypeFactory"
var UNKNOWN = null
var DEMO = null
var NORMAL = null
static var instance = null
static func jget_instance():
    jclinit_LicenseTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_LicenseTypeFactory()
    instance = value
    return value

static var jclinitstate_LicenseTypeFactory = false
static func jclinit_LicenseTypeFactory():
    if jclinitstate_LicenseTypeFactory:
        return
    jclinitstate_LicenseTypeFactory = true
    instance = LicenseTypeFactory.new().jinit_LicenseTypeFactory_0()

func jfields_LicenseTypeFactory():
    self.UNKNOWN = LicenseType.new().jinit_LicenseType_1(CommonStrings.getInstance_0().UNKNOWN)
    self.DEMO = LicenseType.new().jinit_LicenseType_1("Demo")
    self.NORMAL = LicenseType.new().jinit_LicenseType_1("Normal")
    return self

func jinit_LicenseTypeFactory_0():
    jclinit_LicenseTypeFactory()
    super.jinit_JObject_0()
    self.jfields_LicenseTypeFactory()
    return self

static func getInstance_0():
    jclinit_LicenseTypeFactory()
    return LicenseTypeFactory.instance

func getInstance_1(name):
    if (J.s_compareTo_1(self.DEMO.getName_0(), name) == 0):
        return self.DEMO
    elif (J.s_compareTo_1(self.NORMAL.getName_0(), name) == 0):
        return self.NORMAL
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.UNKNOWN

