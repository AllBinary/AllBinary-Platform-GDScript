# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name InventoryDbInitInfo
extends DbInitInfo

const jinterfaces_InventoryDbInitInfo = " "
const jclassname_InventoryDbInitInfo = "org.allbinary.business.init.db.InventoryDbInitInfo"
static var INITFILE = "inventorydbinitdata.dat"
static func jget_INITFILE():
    return INITFILE
static func jset_INITFILE(value):
    INITFILE = value
    return value

func jfields_InventoryDbInitInfo():
    return self

func jinit_InventoryDbInitInfo_0():
    super.jinit_DbInitInfo_2(InventoryDbInitInfo.INITFILE, true)
    self.jfields_InventoryDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InventoryDbInitInfo_1(read):
    super.jinit_DbInitInfo_2(InventoryDbInitInfo.INITFILE, read)
    self.jfields_InventoryDbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

