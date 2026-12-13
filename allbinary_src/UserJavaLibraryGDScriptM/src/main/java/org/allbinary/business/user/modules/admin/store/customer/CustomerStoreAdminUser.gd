# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.customer
class_name CustomerStoreAdminUser
extends User

const jinterfaces_CustomerStoreAdminUser = " "
const jclassname_CustomerStoreAdminUser = "org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUser"

func jfields_CustomerStoreAdminUser():
    return self

func jinit_CustomerStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_CustomerStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CustomerStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_CustomerStoreAdminUser()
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

