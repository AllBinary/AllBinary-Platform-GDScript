# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.product
class_name ProductStoreAdminUser
extends User

const jinterfaces_ProductStoreAdminUser = " "
const jclassname_ProductStoreAdminUser = "org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUser"

func jfields_ProductStoreAdminUser():
    return self

func jinit_ProductStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_ProductStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ProductStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_ProductStoreAdminUser()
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

