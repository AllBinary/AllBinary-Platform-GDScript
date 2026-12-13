# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name LicensingException
extends Exception

const jinterfaces_LicensingException = " "
const jclassname_LicensingException = "org.allbinary.logic.system.security.licensing.LicensingException"
static var serialVersionUID = 1
static func jget_serialVersionUID():
    return serialVersionUID
static func jset_serialVersionUID(value):
    serialVersionUID = value
    return value

func jfields_LicensingException():
    return self

func jinit_LicensingException_0():
    super.jinit_Exception_0()
    self.jfields_LicensingException()
    pass
    return self

func jinit_LicensingException_1(msg):
    super.jinit_Exception_1(msg)
    self.jfields_LicensingException()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

