# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.ship
class_name ShipOrderStoreAdminUser
extends User

const jinterfaces_ShipOrderStoreAdminUser = " "
const jclassname_ShipOrderStoreAdminUser = "org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUser"

func jfields_ShipOrderStoreAdminUser():
    return self

func jinit_ShipOrderStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_ShipOrderStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ShipOrderStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_ShipOrderStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func validateSession_1(weblisketSession):
    super.validateSession_1(weblisketSession)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateSession_1(weblisketSession)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSession_1(weblisketSession):
    weblisketSession.setStoreName_1(getPermissions_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

