# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store
class_name StoreAdminUser
extends User

const jinterfaces_StoreAdminUser = " "
const jclassname_StoreAdminUser = "org.allbinary.business.user.modules.admin.store.StoreAdminUser"

func jfields_StoreAdminUser():
    return self

func jinit_StoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_StoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_StoreAdminUser()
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

