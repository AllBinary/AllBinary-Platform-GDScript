# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name HistoryDbInitInfo
extends DbInitInfo

const jinterfaces_HistoryDbInitInfo = " "
const jclassname_HistoryDbInitInfo = "org.allbinary.business.init.db.HistoryDbInitInfo"
static var INITFILE = "historydbinitdata.dat"
static func jget_INITFILE():
    return INITFILE
static func jset_INITFILE(value):
    INITFILE = value
    return value

func jfields_HistoryDbInitInfo():
    return self

func jinit_HistoryDbInitInfo_0():
    super.jinit_DbInitInfo_2(HistoryDbInitInfo.INITFILE, true)
    self.jfields_HistoryDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_HistoryDbInitInfo_1(read):
    super.jinit_DbInitInfo_2(HistoryDbInitInfo.INITFILE, read)
    self.jfields_HistoryDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

