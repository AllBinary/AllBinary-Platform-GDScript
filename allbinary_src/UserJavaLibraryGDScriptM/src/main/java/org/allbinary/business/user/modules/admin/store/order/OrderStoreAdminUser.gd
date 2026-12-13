# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order
class_name OrderStoreAdminUser
extends User

const jinterfaces_OrderStoreAdminUser = " "
const jclassname_OrderStoreAdminUser = "org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUser"

func jfields_OrderStoreAdminUser():
    return self

func jinit_OrderStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_OrderStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_OrderStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_OrderStoreAdminUser()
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

