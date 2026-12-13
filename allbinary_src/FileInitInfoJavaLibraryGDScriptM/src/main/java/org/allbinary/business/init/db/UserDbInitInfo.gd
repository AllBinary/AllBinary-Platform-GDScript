# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name UserDbInitInfo
extends DbInitInfo

const jinterfaces_UserDbInitInfo = " "
const jclassname_UserDbInitInfo = "org.allbinary.business.init.db.UserDbInitInfo"
static var INITFILE = "userdbinitdata.dat"
static func jget_INITFILE():
    return INITFILE
static func jset_INITFILE(value):
    INITFILE = value
    return value

func jfields_UserDbInitInfo():
    return self

func jinit_UserDbInitInfo_0():
    super.jinit_DbInitInfo_2(UserDbInitInfo.INITFILE, true)
    self.jfields_UserDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserDbInitInfo_1(read):
    super.jinit_DbInitInfo_2(UserDbInitInfo.INITFILE, read)
    self.jfields_UserDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

