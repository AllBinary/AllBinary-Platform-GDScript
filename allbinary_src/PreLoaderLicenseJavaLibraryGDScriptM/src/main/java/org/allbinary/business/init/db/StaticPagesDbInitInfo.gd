# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name StaticPagesDbInitInfo
extends DbInitInfo

const jinterfaces_StaticPagesDbInitInfo = " "
const jclassname_StaticPagesDbInitInfo = "org.allbinary.business.init.db.StaticPagesDbInitInfo"
static var INITFILE = "staticpagesbinitdata.dat"
static func jget_INITFILE():
    return INITFILE
static func jset_INITFILE(value):
    INITFILE = value
    return value

func jfields_StaticPagesDbInitInfo():
    return self

func jinit_StaticPagesDbInitInfo_0():
    super.jinit_DbInitInfo_2(StaticPagesDbInitInfo.INITFILE, true)
    self.jfields_StaticPagesDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StaticPagesDbInitInfo_1(read):
    super.jinit_DbInitInfo_2(StaticPagesDbInitInfo.INITFILE, read)
    self.jfields_StaticPagesDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

