# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name DbInitInfo
extends DbConnectionInfo

const jinterfaces_DbInitInfo = " "
const jclassname_DbInitInfo = "org.allbinary.business.init.db.DbInitInfo"

func jfields_DbInitInfo():
    return self

func jinit_DbInitInfo_2(initFileName, read):
    super.jinit_DbConnectionInfo_0()
    self.jfields_DbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getUrl_0():
    var url = super.getUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    PreLogUtil.put_3((J.jstrs("Url: ") + J.jstrs(url)), self, "getUrl")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return url

func write_0():
    pass

func load_0():
    pass

func setHasRead_1(value):
    pass

