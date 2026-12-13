# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.adjust
class_name AdjustOrderStoreAdminUser
extends User

const jinterfaces_AdjustOrderStoreAdminUser = " "
const jclassname_AdjustOrderStoreAdminUser = "org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUser"

func jfields_AdjustOrderStoreAdminUser():
    return self

func jinit_AdjustOrderStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_AdjustOrderStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AdjustOrderStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_AdjustOrderStoreAdminUser()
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

