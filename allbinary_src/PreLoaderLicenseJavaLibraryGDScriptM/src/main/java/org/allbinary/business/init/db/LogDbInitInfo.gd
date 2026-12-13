# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name LogDbInitInfo
extends DbInitInfo

const jinterfaces_LogDbInitInfo = " "
const jclassname_LogDbInitInfo = "org.allbinary.business.init.db.LogDbInitInfo"
static var INITFILE = "logdbinitdata.dat"
static func jget_INITFILE():
    return INITFILE
static func jset_INITFILE(value):
    INITFILE = value
    return value

func jfields_LogDbInitInfo():
    return self

func jinit_LogDbInitInfo_0():
    super.jinit_DbInitInfo_2(LogDbInitInfo.INITFILE, true)
    self.jfields_LogDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_LogDbInitInfo_1(read):
    super.jinit_DbInitInfo_2(LogDbInitInfo.INITFILE, read)
    self.jfields_LogDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

