# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name LicenseType
extends JObject

const jinterfaces_LicenseType = " "
const jclassname_LicenseType = "org.allbinary.logic.system.security.licensing.LicenseType"
var name = null

func jfields_LicenseType():
    return self

func jinit_LicenseType_1(name):
    super.jinit_JObject_0()
    self.jfields_LicenseType()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setName_1(name):
    self.name = name

func getName_0():
    return self.name

